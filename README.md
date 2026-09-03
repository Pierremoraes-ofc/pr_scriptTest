# pr_scriptTest

Resource simples para testar o `pr_bridge` como biblioteca.

## Target + Gizmo em hidrantes

O cliente registra `pr_lib.target.addModel` para os hidrantes do mapa. Aponte o target para um hidrante e escolha **Abrir Gizmo no hidrante**.

- `ENTER`: confirma a posição local e imprime coordenadas/rotação no console F8;
- `BACKSPACE`: cancela e restaura a posição original;
- `TAB`: alterna o modo de precisão do gizmo.

Para homologar especificamente o motor nativo do bridge, defina `Config.Target = "native"` no `pr_bridge` e reinicie o servidor por completo.

Durante a coexistência, o `ox_target` permanece no `ALT esquerdo` e o target nativo aparece como **`(pr_bridge) Target`**, inicialmente no `ALT direito`. A tecla pode ser alterada em **Configurações > Teclas > FiveM**.

## Como usar

1. Garanta que `pr_bridge` inicia antes deste resource.
2. Adicione no `server.cfg`:

```cfg
ensure pr_bridge
ensure pr_scriptTest
```

3. Dentro do jogo, use:

```text
/prtest
```

O menu usa apenas `@pr_bridge/init.lua` no manifest e chama `pr_lib` para notify, menus, cache, framework, inventario e progressbar.


## Matriz de callbacks

A matriz é protegida pela ACE `pr_bridge.developer`. O modo `status` é somente leitura e pode ser consultado em produção; qualquer fault injection é bloqueado em `production`, inclusive quando o evento é chamado diretamente.

```text
/prcbtest status
/prcbtest safe
/prcbtest limits
/prcbtest forged <serverId de outro jogador>
/prcbtest drop <serverId de outro jogador>
/prcbtest stop
```

### Homologação em servidor fechado

1. Defina temporariamente o ambiente e reinicie de forma coordenada:

```cfg
setr pr_bridge:environment development
```

2. Primeiro mantenha o callback legado e execute `status` e `safe`.
3. Depois ative `setr pr_bridge:callback:secure true`, reinicie o `pr_bridge` e todos os consumidores de `@pr_bridge/init.lua`, então repita `status` e `safe`.
4. Para `limits`, use temporariamente limites pequenos e distintos:

```cfg
setr pr_bridge:callback:maxPending 64
setr pr_bridge:callback:maxPendingPerPlayer 16
setr pr_bridge:callback:maxInboundPerPlayer 16
```

Valores de fronteira acima de 64 são recusados pela matriz para evitar carga acidental.
5. `forged` e `drop` exigem dois jogadores diferentes e callback seguro.
6. Em `drop`, o segundo jogador deve desconectar em até 10 segundos.
7. Em `stop`, execute `restart pr_scriptTest` imediatamente e confira no F8 a razão `resource_stopped`.

### Casos cobertos

- ambiente e protocolo iguais no client/server;
- callback client -> server;
- callback server -> client;
- callback inexistente e timeout;
- resposta tardia ignorada;
- erro de handler encapsulado no protocolo seguro;
- cancelamento e limpeza;
- limite de pendências client/server;
- resposta com source incorreto;
- limpeza após `playerDropped`;
- limpeza após `onResourceStop`.

Não deixe `development`, `test` ou limites reduzidos no `server.cfg` público depois da homologação.


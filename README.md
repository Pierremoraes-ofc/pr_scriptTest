# pr_scriptTest

Resource simples para testar o `pr_bridge` como biblioteca.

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



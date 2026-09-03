-- PR Bridge SQL Backup
-- Mode: both
-- Tables: 162
SET FOREIGN_KEY_CHECKS=0;

-- Structure for `ar_prop_groups`
DROP TABLE IF EXISTS `ar_prop_groups`;
CREATE TABLE `ar_prop_groups` (
  `group_name` varchar(64) NOT NULL,
  `enabled` tinyint(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`group_name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `ar_props`
DROP TABLE IF EXISTS `ar_props`;
CREATE TABLE `ar_props` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `model` varchar(64) NOT NULL,
  `pos_x` float NOT NULL,
  `pos_y` float NOT NULL,
  `pos_z` float NOT NULL,
  `quat_x` float NOT NULL DEFAULT 0,
  `quat_y` float NOT NULL DEFAULT 0,
  `quat_z` float NOT NULL DEFAULT 0,
  `quat_w` float NOT NULL DEFAULT 1,
  `group_name` varchar(64) NOT NULL,
  `render_distance` float NOT NULL DEFAULT 200,
  `expires_at` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_group` (`group_name`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- Structure for `ar_props_player_access`
DROP TABLE IF EXISTS `ar_props_player_access`;
CREATE TABLE `ar_props_player_access` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(64) NOT NULL,
  `name` varchar(64) NOT NULL,
  `groups` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `zones` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `max_expiry` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_identifier` (`identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `bank_accounts_new`
DROP TABLE IF EXISTS `bank_accounts_new`;
CREATE TABLE `bank_accounts_new` (
  `id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` int(11) DEFAULT 0,
  `transactions` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auth` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isFrozen` int(11) DEFAULT 0,
  `creator` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `bank_accounts_new`
INSERT INTO `bank_accounts_new` (`id`, `amount`, `transactions`, `auth`, `isFrozen`, `creator`) VALUES
('bcso', 0, '[]', '[]', 0, NULL),
('cardealer', 0, '[]', '[]', 0, NULL),
('bus', 0, '[]', '[]', 0, NULL),
('reporter', 0, '[]', '[]', 0, NULL),
('vineyard', 0, '[]', '[]', 0, NULL),
('lawyer', 0, '[]', '[]', 0, NULL),
('taxi', 0, '[]', '[]', 0, NULL),
('mechanic', 0, '[]', '[]', 0, NULL),
('tow', 0, '[]', '[]', 0, NULL),
('realestate', 0, '[]', '[]', 0, NULL),
('unemployed', 0, '[]', '[]', 0, NULL),
('hotdog', 0, '[]', '[]', 0, NULL),
('trucker', 0, '[]', '[]', 0, NULL),
('judge', 0, '[]', '[]', 0, NULL),
('ambulance', 205000, '[]', '[]', 0, NULL),
('sasp', 0, '[]', '[]', 0, NULL),
('police', 23200, '[{"time":1783460832,"message":"forge-core:shop-sale","issuer":"Forge Core","trans_id":"0cdeb631-a611-4bed-8ef3-cb55601fd29a","amount":3200,"title":"Venda da loja","trans_type":"deposit","receiver":"Policia"},{"time":1783460810,"message":"Pierre Mkz has withdrawed $833","issuer":"Pierre Mkz","trans_id":"95c3787c-e9d2-4040-998f-e1ead956670a","amount":833,"title":"Personal Account / police","trans_type":"withdraw","receiver":"Pierre Mkz"},{"message":"forge-core:shop-sale","issuer":"Forge Core","amount":832,"trans_id":"ac1df8cd-5687-4fa8-ac5a-509b8ee39c74","trans_type":"deposit","title":"Venda da loja","time":1783263652,"receiver":"Policia"},{"message":"Pierre Mkz has deposited $1","issuer":"Pierre Mkz","amount":1,"trans_id":"f24b6476-6e74-4357-a0e1-c7dc05dc58a0","trans_type":"deposit","title":"Personal Account / police","time":1783263613,"receiver":"Pierre Mkz"},{"message":"Pierre Mkz has withdrawed $60","issuer":"Pierre Mkz","amount":60,"trans_id":"9b0eae90-b9a0-44b7-8cbb-b187727ece72","trans_type":"withdraw","title":"Personal Account / police","time":1783263602,"receiver":"Pierre Mkz"},{"amount":20040,"message":"forge-core:shop-sale","time":1783260882,"trans_id":"ef4cbe21-9a9c-45a2-993e-ccd120cf2d19","trans_type":"deposit","title":"Venda da loja","issuer":"Forge Core","receiver":"Policia"},{"amount":20,"message":"forge-core:shop-sale","time":1783260868,"trans_id":"b07fe719-2cef-4897-aaa4-8caf45977221","trans_type":"deposit","title":"Venda da loja","issuer":"Forge Core","receiver":"Policia"},{"amount":9300,"message":"Pierre Mkz has withdrawed $9300","time":1783260828,"trans_id":"defc7e4d-711f-4473-a3bc-8b132a6d058a","trans_type":"withdraw","title":"Personal Account / police","issuer":"Pierre Mkz","receiver":"Pierre Mkz"},{"time":1783258451,"message":"forge-core:shop-sale","amount":9300,"trans_id":"4bf43d13-4189-4b2f-9818-85553e8a3dd6","trans_type":"deposit","title":"Venda da loja","issuer":"Forge Core","receiver":"Policia"}]', '[]', 0, NULL),
('garbage', 0, '[]', '[]', 0, NULL),
('triads', 0, '[]', '[]', 0, NULL),
('families', 0, '[]', '[]', 0, NULL),
('none', 0, '[]', '[]', 0, NULL),
('lostmc', 0, '[]', '[]', 0, NULL),
('ballas', 0, '[]', '[]', 0, NULL),
('vagos', 0, '[]', '[]', 0, NULL),
('cartel', 0, '[]', '[]', 0, NULL),
('teste_mei', 1351356, '[{"message":"Pierre Mkz has transfered $811799","title":"Personal Account / ETK100KY","trans_id":"79b9303a-fb24-41b0-92f2-e220a6807dc1","issuer":"Pierre Mkz","receiver":"Teste MEI","time":1782176054,"trans_type":"deposit","amount":811799},{"message":"Pierre Mkz has transfered $500000","title":"Personal Account / ETK100KY","trans_id":"125bf6c7-2f5e-4beb-8f0e-b1986c880096","issuer":"Pierre Mkz","receiver":"Teste MEI","time":1782176037,"trans_type":"deposit","amount":500000},{"message":"Pierre Mkz has deposited $39557","title":"Personal Account / teste_mei","trans_id":"3788014a-4867-4b5b-8393-4ab6919437a0","issuer":"Pierre Mkz","receiver":"Pierre Mkz","time":1782175891,"trans_type":"deposit","amount":39557}]', '[]', 0, NULL),
('government', 0, '[]', '[]', 0, NULL),
('firefighter', 0, '[]', '[]', 0, NULL),
('yacuza', 0, '[]', '[]', 0, NULL);

-- Structure for `bans`
DROP TABLE IF EXISTS `bans`;
CREATE TABLE `bans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discord` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expire` int(11) DEFAULT NULL,
  `bannedby` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LeBanhammer',
  PRIMARY KEY (`id`),
  KEY `license` (`license`),
  KEY `discord` (`discord`),
  KEY `ip` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `bodycam_recordings`
DROP TABLE IF EXISTS `bodycam_recordings`;
CREATE TABLE `bodycam_recordings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cid` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recording` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_cid` (`cid`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `bodycam_recordings`
INSERT INTO `bodycam_recordings` (`id`, `cid`, `recording`, `created_at`) VALUES
(1, 'char1:cd85b26c02736aeda308a9908feca5aa10c7a9d2', '"https://r2.fivemanage.com/wateyovObA4P7reqqSJxn/ElADy14z9AQH.webm"', 1757090983000.0);

-- Structure for `codem_adminmenu`
DROP TABLE IF EXISTS `codem_adminmenu`;
CREATE TABLE `codem_adminmenu` (
  `identifier` varchar(50) DEFAULT NULL,
  `permissiondata` longtext DEFAULT NULL,
  `historydata` longtext DEFAULT NULL,
  `bandata` longtext DEFAULT NULL,
  `profiledata` longtext DEFAULT NULL,
  UNIQUE KEY `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `codem_adminmenu`
INSERT INTO `codem_adminmenu` (`identifier`, `permissiondata`, `historydata`, `bandata`, `profiledata`) VALUES
('ETK100KY', '{"bring":true,"spectate":true,"addmoney":true,"giveitem":true,"kill":true,"openinventory":true,"showcoords":true,"armor":true,"copyvector3":true,"changejob":true,"copyvector4":true,"giveperm":true,"offlineban":true,"copyheading":true,"announcement":true,"takescreenshot":true,"revive":true,"goto":true,"devlaser":true,"gastank":true,"addvehicletoplayer":true,"copyxyz":true,"sendpm":true,"bannedplayers":true,"giveclothingmenu":true,"allkick":true,"allpermission":true,"cleararea":true,"playername":true,"givevehicle":true,"noclip":true,"playerinfo":true,"weather":true,"adminduty":true,"clearinventory":true,"clearvehicle":true,"heal":true,"freeze":true,"repairvehicle":true,"invisible":true,"godmode":true,"ban":true,"servertime":true,"kick":true}', '[]', '[]', '{"name":"Pierre Mkz","avatar":"https://cdn.discordapp.com/attachments/983471660684423240/1147567519712940044/example-pp.png","license":"license2:96d348f246a7b8d3624f6d7190ec5355d126076d","steam":"","identifier":"ETK100KY","ip":"192.168.1.10","token":"4:f8e62a8c83300fde6c2d960796aa76f1b6808a87270d7d571d50d326863915b1","discord":"<@340522406332465152>"}');

-- Structure for `dealers`
DROP TABLE IF EXISTS `dealers`;
CREATE TABLE `dealers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `time` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `createdby` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `ds_blipcreator`
DROP TABLE IF EXISTS `ds_blipcreator`;
CREATE TABLE `ds_blipcreator` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `engate_profiles`
DROP TABLE IF EXISTS `engate_profiles`;
CREATE TABLE `engate_profiles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(12) NOT NULL,
  `type` varchar(16) NOT NULL DEFAULT 'hitch',
  `model` varchar(64) NOT NULL,
  `offset_x` float NOT NULL DEFAULT 0,
  `offset_y` float NOT NULL DEFAULT -1,
  `offset_z` float NOT NULL DEFAULT 0,
  `rot_x` float NOT NULL DEFAULT 0,
  `rot_y` float NOT NULL DEFAULT 0,
  `rot_z` float NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plate_type` (`plate`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `forge_blip`
DROP TABLE IF EXISTS `forge_blip`;
CREATE TABLE `forge_blip` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `forge_blip`
INSERT INTO `forge_blip` (`id`, `name`, `data`) VALUES
(1, 'Teste Blip', '{"SpriteImg":"https://docs.fivem.net/blips/radar_police_heli.png","coords":{"x":121.26593780517578,"y":-161.024169921875,"z":67.107666015625},"Sprite":43,"sRange":false,"hideb":false,"colors":0,"alpha":255,"ftimer":50000,"scImg":"rgb(113, 203, 113)","tickb":false,"scale":1,"outline":false,"items":0,"sColor":2,"bflash":false}');

-- Structure for `fox_engine_ac_logs`
DROP TABLE IF EXISTS `fox_engine_ac_logs`;
CREATE TABLE `fox_engine_ac_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `player_id` varchar(64) NOT NULL,
  `player_name` varchar(100) DEFAULT NULL,
  `item_name` varchar(100) DEFAULT NULL,
  `reason` varchar(100) DEFAULT NULL,
  `barcode` varchar(128) DEFAULT NULL,
  `detected_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_player` (`player_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `fox_engine_barcodes`
DROP TABLE IF EXISTS `fox_engine_barcodes`;
CREATE TABLE `fox_engine_barcodes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `barcode` varchar(128) NOT NULL,
  `player_id` varchar(64) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `origin` varchar(50) NOT NULL DEFAULT 'system',
  `created_at` int(10) unsigned NOT NULL,
  `expiry` int(10) unsigned NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `invalidated` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `barcode` (`barcode`),
  KEY `idx_barcode` (`barcode`),
  KEY `idx_player` (`player_id`),
  KEY `idx_item` (`item_name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `fox_engine_config`
DROP TABLE IF EXISTS `fox_engine_config`;
CREATE TABLE `fox_engine_config` (
  `key` varchar(100) NOT NULL,
  `value` text NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`key`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Data for `fox_engine_config`
INSERT INTO `fox_engine_config` (`key`, `value`, `updated_at`) VALUES
('ac_secret_key', 'TROQUE_ISSO_POR_ALGO_LONGO_E_ALEATORIO', 1774329559000.0);

-- Structure for `frkn_dispatch`
DROP TABLE IF EXISTS `frkn_dispatch`;
CREATE TABLE `frkn_dispatch` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(50) NOT NULL,
  `map_data` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=330 DEFAULT CHARSET=utf8;

-- Structure for `frkn_dispatch_data`
DROP TABLE IF EXISTS `frkn_dispatch_data`;
CREATE TABLE `frkn_dispatch_data` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Unit` varchar(100) NOT NULL,
  `unitdata` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `profession` varchar(50) DEFAULT 'police',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- Data for `frkn_dispatch_data`
INSERT INTO `frkn_dispatch_data` (`id`, `Unit`, `unitdata`, `created_at`, `profession`) VALUES
(2, 'testt', '[{"name":"Zarrtt Zorrtt","license":"license:cd85b26c02736aeda308a9908feca5aa10c7a9d2","callsign":4,"id":4,"rank":"boss","added_at":"2025-09-17 23:48:56","citizenid":"license:cd85b26c02736aeda308a9908feca5aa10c7a9d2"}]', 1758152909000.0, 'police');

-- Structure for `frkn_dispatch_drawing_permissions`
DROP TABLE IF EXISTS `frkn_dispatch_drawing_permissions`;
CREATE TABLE `frkn_dispatch_drawing_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `officer_id` varchar(50) NOT NULL,
  `officer_name` varchar(100) NOT NULL,
  `permission` tinyint(1) NOT NULL DEFAULT 0,
  `granted_by` varchar(100) NOT NULL,
  `granted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `officer_profession` varchar(50) DEFAULT 'police',
  `granted_by_profession` varchar(50) DEFAULT 'police',
  PRIMARY KEY (`id`),
  UNIQUE KEY `officer_id` (`officer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8;

-- Structure for `frkn_evidence_scans`
DROP TABLE IF EXISTS `frkn_evidence_scans`;
CREATE TABLE `frkn_evidence_scans` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `evidence_id` varchar(32) NOT NULL,
  `type` varchar(32) NOT NULL,
  `container` varchar(16) NOT NULL,
  `street` varchar(120) NOT NULL,
  `created` int(10) unsigned NOT NULL,
  `citizenid` varchar(64) DEFAULT '',
  `victim` varchar(64) DEFAULT '',
  `shooter` varchar(64) DEFAULT '',
  `shot` varchar(64) DEFAULT '',
  `memo` text DEFAULT NULL,
  `source_identifier` varchar(64) DEFAULT '',
  `inserted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4;

-- Structure for `frkn_pd_cloth`
DROP TABLE IF EXISTS `frkn_pd_cloth`;
CREATE TABLE `frkn_pd_cloth` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `data` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4;

-- Structure for `frkn_pd_job_grade_perms`
DROP TABLE IF EXISTS `frkn_pd_job_grade_perms`;
CREATE TABLE `frkn_pd_job_grade_perms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `job_grade_id` int(10) unsigned NOT NULL,
  `can_hire` tinyint(1) NOT NULL DEFAULT 0,
  `can_promote` tinyint(1) NOT NULL DEFAULT 0,
  `can_view_balance` tinyint(1) NOT NULL DEFAULT 0,
  `can_withdraw` tinyint(1) NOT NULL DEFAULT 0,
  `can_manage_evidence` tinyint(1) NOT NULL DEFAULT 0,
  `can_read_report` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_grade` (`job_grade_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

-- Data for `frkn_pd_job_grade_perms`
INSERT INTO `frkn_pd_job_grade_perms` (`id`, `job_grade_id`, `can_hire`, `can_promote`, `can_view_balance`, `can_withdraw`, `can_manage_evidence`, `can_read_report`) VALUES
(1, 0, 1, 0, 0, 0, 0, 0),
(2, 1, 1, 0, 1, 1, 1, 1),
(3, 2, 0, 1, 0, 0, 0, 1),
(4, 3, 1, 1, 1, 1, 1, 1),
(5, 4, 1, 1, 1, 1, 1, 1);

-- Structure for `frkn_pd_job_grades`
DROP TABLE IF EXISTS `frkn_pd_job_grades`;
CREATE TABLE `frkn_pd_job_grades` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `job_name` varchar(64) NOT NULL,
  `grade` int(10) unsigned NOT NULL,
  `label` varchar(64) NOT NULL,
  `payment` int(11) NOT NULL DEFAULT 0,
  `is_boss` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_job_grade` (`job_name`,`grade`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

-- Data for `frkn_pd_job_grades`
INSERT INTO `frkn_pd_job_grades` (`id`, `job_name`, `grade`, `label`, `payment`, `is_boss`) VALUES
(1, 'police', 0, 'Recruit', 50, 1),
(2, 'police', 1, 'Officer', 75, 0),
(3, 'police', 2, 'Sergeant', 100, 0),
(4, 'police', 3, 'Lieutenant', 125, 0),
(5, 'police', 4, 'Chief', 150, 0);

-- Structure for `frkn_pd_reports`
DROP TABLE IF EXISTS `frkn_pd_reports`;
CREATE TABLE `frkn_pd_reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job` varchar(100) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `report` text DEFAULT NULL,
  `anonymous` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8;

-- Structure for `frkn_pd_vaults`
DROP TABLE IF EXISTS `frkn_pd_vaults`;
CREATE TABLE `frkn_pd_vaults` (
  `id` int(11) DEFAULT NULL,
  `station` int(11) DEFAULT NULL,
  `vault` int(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `frkn_pd_vaults`
INSERT INTO `frkn_pd_vaults` (`id`, `station`, `vault`) VALUES
(1, 1, 11012100);

-- Structure for `frkn_pd_vaults_log`
DROP TABLE IF EXISTS `frkn_pd_vaults_log`;
CREATE TABLE `frkn_pd_vaults_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `station` int(11) DEFAULT NULL,
  `action` varchar(50) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `update_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8;

-- Data for `frkn_pd_vaults_log`
INSERT INTO `frkn_pd_vaults_log` (`id`, `station`, `action`, `name`, `amount`, `update_date`) VALUES
(40, 1, 'deposit', 'Furkan Test', 100, 1756263600000.0),
(41, 1, 'withdraw', 'Furkan Test', 100, 1756263600000.0),
(42, 1, 'withdraw', 'Zarrtt Zorrtt', 1000, 1757041200000.0),
(43, 1, 'withdraw', 'Zarrtt Zorrtt', 100, 1757127600000.0),
(44, 1, 'withdraw', 'Zarrtt Zorrtt', 100, 1757127600000.0),
(45, 1, 'deposit', 'Zarrtt Zorrtt', 100, 1757386800000.0),
(46, 1, 'withdraw', 'Zarrtt Zorrtt', 1000, 1757386800000.0),
(47, 1, 'deposit', 'Pierre Mkz', 10000, 1780801200000.0),
(48, 1, 'deposit', 'Pierre Mkz', 10000, 1780801200000.0),
(49, 1, 'deposit', 'Pierre Mkz', 1000000, 1780801200000.0),
(50, 1, 'deposit', 'Pierre Mkz', 1000000, 1780801200000.0),
(51, 1, 'deposit', 'Pierre Mkz', 10000000, 1780801200000.0),
(52, 1, 'deposit', 'Pierre Mkz', 10000000, 1780801200000.0);

-- Structure for `frkn_radio_channels`
DROP TABLE IF EXISTS `frkn_radio_channels`;
CREATE TABLE `frkn_radio_channels` (
  `channel_id` varchar(50) NOT NULL,
  `password` varchar(100) DEFAULT '',
  PRIMARY KEY (`channel_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `frkn_radio_channels`
INSERT INTO `frkn_radio_channels` (`channel_id`, `password`) VALUES
('1', ''),
('11', '11'),
('15', '15'),
('2', ''),
('22', '22'),
('3', ''),
('4', ''),
('8', '');

-- Structure for `frkn_radio_chat`
DROP TABLE IF EXISTS `frkn_radio_chat`;
CREATE TABLE `frkn_radio_chat` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `channel_id` varchar(50) NOT NULL,
  `identifier` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `avatar` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `channel_id` (`channel_id`),
  CONSTRAINT `frkn_radio_chat_ibfk_1` FOREIGN KEY (`channel_id`) REFERENCES `frkn_radio_channels` (`channel_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8;

-- Structure for `frkn_radio_members`
DROP TABLE IF EXISTS `frkn_radio_members`;
CREATE TABLE `frkn_radio_members` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `channel_id` varchar(50) NOT NULL,
  `identifier` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `channel_id` (`channel_id`),
  CONSTRAINT `frkn_radio_members_ibfk_1` FOREIGN KEY (`channel_id`) REFERENCES `frkn_radio_channels` (`channel_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8;

-- Data for `frkn_radio_members`
INSERT INTO `frkn_radio_members` (`id`, `channel_id`, `identifier`, `name`) VALUES
(71, '2', 'char1:cd85b26c02736aeda308a9908feca5aa10c7a9d2', 'FURKAN');

-- Structure for `fuel_stations`
DROP TABLE IF EXISTS `fuel_stations`;
CREATE TABLE `fuel_stations` (
  `location` int(11) NOT NULL,
  `owned` int(11) DEFAULT 0,
  `owner` varchar(50) DEFAULT '0',
  `fuel` int(11) DEFAULT 100000,
  `fuelprice` int(11) DEFAULT 3,
  `balance` int(255) DEFAULT 0,
  `label` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`location`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `fuel_stations`
INSERT INTO `fuel_stations` (`location`, `owned`, `owner`, `fuel`, `fuelprice`, `balance`, `label`) VALUES
(1, 0, '0', 100000, 3, 0, 'Davis Avenue Ron'),
(2, 0, '0', 100000, 3, 0, 'Grove Street LTD'),
(3, 0, '0', 100000, 3, 0, 'Dutch London Xero'),
(4, 0, '0', 100000, 3, 0, 'Little Seoul LTD'),
(5, 1, 'ETK100KY', 100000, 3, 0, 'Strawberry Ave Xero'),
(6, 0, '0', 100000, 3, 0, 'Popular Street Ron'),
(7, 0, '0', 100000, 3, 0, 'Capital Blvd Ron'),
(8, 0, '0', 100000, 3, 0, 'Mirror Park LTD'),
(9, 0, '0', 100000, 3, 0, 'Clinton Ave Globe Oil'),
(10, 0, '0', 100000, 3, 0, 'North Rockford Ron'),
(11, 0, '0', 100000, 3, 0, 'Great Ocean Xero'),
(12, 0, '0', 100000, 3, 0, 'Paleto Blvd Xero'),
(13, 0, '0', 100000, 3, 0, 'Paleto Ron'),
(14, 0, '0', 100000, 3, 0, 'Paleto Globe Oil'),
(15, 0, '0', 100000, 3, 0, 'Grapeseed LTD'),
(16, 0, '0', 100000, 3, 0, 'Sandy Shores Xero'),
(17, 0, '0', 100000, 3, 0, 'Sandy Shores Globe Oil'),
(18, 0, '0', 100000, 3, 0, 'Senora Freeway Xero'),
(19, 0, '0', 100000, 3, 0, 'Harmony Globe Oil'),
(20, 0, '0', 100000, 3, 0, 'Route 68 Globe Oil'),
(21, 0, '0', 100000, 3, 0, 'Route 68 Workshop Globe Oil'),
(22, 0, '0', 100000, 3, 0, 'Route 68 Xero'),
(23, 0, '0', 100000, 3, 0, 'Route 68 Ron'),
(24, 0, '0', 100000, 3, 0, 'Rex''s Diner Globe Oil'),
(25, 0, '0', 100000, 3, 0, 'Palmino Freeway Ron'),
(26, 0, '0', 100000, 3, 0, 'North Rockford LTD'),
(27, 0, '0', 100000, 3, 0, 'Alta Street Globe Oil');

-- Structure for `gangs_metadata`
DROP TABLE IF EXISTS `gangs_metadata`;
CREATE TABLE `gangs_metadata` (
  `gang_name` varchar(50) NOT NULL,
  `level` int(11) NOT NULL DEFAULT 1,
  `xp` int(11) NOT NULL DEFAULT 0,
  `bank_money` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`gang_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `gangs_metadata`
INSERT INTO `gangs_metadata` (`gang_name`, `level`, `xp`, `bank_money`) VALUES
('', 1, 0, 71694),
('ballas', 1, 50, 228864);

-- Structure for `houses`
DROP TABLE IF EXISTS `houses`;
CREATE TABLE `houses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(50) DEFAULT NULL,
  `object_id` int(11) DEFAULT NULL,
  `owner` varchar(120) DEFAULT NULL,
  `owner_name` varchar(80) DEFAULT NULL,
  `renter` varchar(120) DEFAULT NULL,
  `renter_name` varchar(80) DEFAULT NULL,
  `name` longtext DEFAULT '',
  `description` longtext DEFAULT NULL,
  `region` varchar(70) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `keys` longtext NOT NULL DEFAULT '[]',
  `permissions` longtext DEFAULT '[]',
  `metadata` longtext NOT NULL DEFAULT '[]',
  `sale` longtext DEFAULT '[]',
  `rental` longtext DEFAULT '[]',
  `last_enter` int(11) DEFAULT NULL,
  `creator` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `houses`
INSERT INTO `houses` (`id`, `type`, `object_id`, `owner`, `owner_name`, `renter`, `renter_name`, `name`, `description`, `region`, `address`, `keys`, `permissions`, `metadata`, `sale`, `rental`, `last_enter`, `creator`) VALUES
(1, 'mlo', NULL, 'ETK100KY', 'Pierre Mkz', NULL, NULL, 'Teste Casa', 'sadadasd asdasd asd as', 'Strawberry', 'Forum Drive', '["1-4831XZG901"]', '[]', '{"upgrades":{"furnitureLimit":4,"antiBurglaryDoors":true,"smartPeephole":true,"alarm":true},"waterUsage":0,"allowFurnitureOutside":false,"permissionsLimit":"5","menu":{"x":-15.54276466369628,"y":-1439.9324951171876,"z":31.25309944152832,"w":138.42782592773438},"keysLimit":"3","lastCadastralPeriod":"06:2026","storage":{"z":31.55156326293945,"weight":100,"y":-1429.6595458984376,"slots":50,"x":-12.6279125213623},"zone":{"points":[{"x":-27.7084789276123,"y":-1451.5152587890626},{"x":-27.32525634765625,"y":-1422.821044921875},{"x":-19.36109542846679,"y":-1422.398681640625},{"x":-7.11818885803222,"y":-1418.3321533203126},{"x":-6.9911093711853,"y":-1430.197509765625},{"x":-6.8268871307373,"y":-1439.883544921875},{"x":-6.97268962860107,"y":-1449.68408203125}],"minZ":27.63517951965332,"maxZ":36.63517951965332,"area":603},"doors":[{"heading":138.42782592773438,"locked":true,"coords":{"x":-14.21036148071289,"y":-1441.120361328125,"z":31.34149742126465},"distance":1.5}],"wardrobe":{"x":-18.7862319946289,"y":-1439.019287109375,"z":31.40055656433105},"interiorZone":{"points":[{"x":-19.79991340637207,"y":-1442.8807373046876},{"x":-19.80325126647949,"y":-1442.95556640625},{"x":-19.88379669189453,"y":-1429.7158203125},{"x":-18.69756126403808,"y":-1429.4287109375},{"x":-15.63845062255859,"y":-1429.259765625},{"x":-15.52968311309814,"y":-1426.693603515625},{"x":-9.03454494476318,"y":-1426.6129150390626},{"x":-8.91899394989013,"y":-1430.8397216796876},{"x":-8.07087898254394,"y":-1430.9053955078126},{"x":-7.99695587158203,"y":-1430.9044189453126},{"x":-7.86355543136596,"y":-1438.173583984375},{"x":-7.45551586151123,"y":-1438.1728515625},{"x":-7.40443468093872,"y":-1438.083740234375},{"x":-7.44576597213745,"y":-1439.9256591796876},{"x":-7.81762933731079,"y":-1440.014892578125},{"x":-7.8433609008789,"y":-1443.0341796875},{"x":-12.65838146209716,"y":-1443.171875},{"x":-12.8115234375,"y":-1442.00146484375},{"x":-15.85169410705566,"y":-1441.4512939453126},{"x":-15.8337984085083,"y":-1442.979248046875},{"x":-19.54579544067382,"y":-1443.46435546875}],"minZ":27.63517951965332,"maxZ":36.63517951965332,"area":177},"locked":false,"lightState":false,"allowFurnitureInside":false}', '{"defaultActive":true,"price":500,"defaultPrice":500,"active":false}', '{"defaultActive":false,"price":0,"defaultPrice":0,"active":false}', NULL, 'ETK100KY');

-- Structure for `houses_bills`
DROP TABLE IF EXISTS `houses_bills`;
CREATE TABLE `houses_bills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `house_id` int(11) NOT NULL,
  `period` varchar(50) NOT NULL DEFAULT '',
  `type` varchar(50) DEFAULT NULL,
  `total` float DEFAULT 0,
  `paid` tinyint(1) DEFAULT 0,
  `details` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_period_per_house_type` (`house_id`,`period`,`type`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `houses_bills`
INSERT INTO `houses_bills` (`id`, `house_id`, `period`, `type`, `total`, `paid`, `details`) VALUES
(1, 1, '06:2026', 'services', 80, 0, '{"water":0.0,"electricityUsage":0,"electricity":0,"rateInfo":{"electricity":0.0115,"water":0.5,"internet":80.0},"internet":80,"waterUsage":0}');

-- Structure for `houses_furniture`
DROP TABLE IF EXISTS `houses_furniture`;
CREATE TABLE `houses_furniture` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `house_id` int(11) NOT NULL,
  `position` longtext DEFAULT NULL,
  `model` varchar(70) DEFAULT NULL,
  `stored` int(11) DEFAULT 0,
  `metadata` longtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `houses_furniture_list`
DROP TABLE IF EXISTS `houses_furniture_list`;
CREATE TABLE `houses_furniture_list` (
  `model` varchar(80) NOT NULL,
  `label` varchar(80) DEFAULT NULL,
  `price` int(11) DEFAULT 0,
  `deliverySize` int(11) DEFAULT 1,
  `tag` varchar(50) DEFAULT NULL,
  `isOutdoor` int(11) DEFAULT 1,
  `isIndoor` int(11) DEFAULT 1,
  `interactableName` varchar(50) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL,
  PRIMARY KEY (`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `houses_furniture_list`
INSERT INTO `houses_furniture_list` (`model`, `label`, `price`, `deliverySize`, `tag`, `isOutdoor`, `isIndoor`, `interactableName`, `metadata`) VALUES
('apa_mp_h_acc_rugwooll_03', 'Wool Rug', 450, 2, 'decorations', 0, 1, NULL, NULL),
('apa_mp_h_bed_chestdrawer_02', 'Modern Chest of Drawers (Dark)', 7800, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
('apa_mp_h_bed_double_09', 'Double Bed (Black Upholstered)', 3800, 3, 'bed', 0, 1, NULL, NULL),
('apa_mp_h_bed_wide_05', 'Wide Bed (Red Frame)', 2800, 3, 'bed', 0, 1, NULL, NULL),
('apa_mp_h_bed_with_table_02', 'Double Bed with Built-in Table', 4500, 3, 'bed', 0, 1, NULL, NULL),
('apa_mp_h_din_table_01', 'Glass Dining Table', 7000, 3, 'table', 1, 1, NULL, NULL),
('apa_mp_h_stn_chairarm_01', 'Modern Armchair (Mustard)', 2000, 2, 'chair', 0, 1, NULL, NULL),
('apa_mp_h_stn_chairstrip_03', 'Armchair (Red Fabric)', 2000, 3, 'chair', 0, 1, NULL, NULL),
('apa_mp_h_stn_chairstrip_08', 'Armchair (Cyan Fabric)', 2000, 3, 'chair', 0, 1, NULL, NULL),
('apa_mp_h_stn_sofacorn_01', 'Corner Sofa (L-Shaped, Cream)', 4950, 3, 'sofa', 1, 1, NULL, NULL),
('apa_mp_h_stn_sofacorn_08', 'Corner Sofa (Beige, Cushioned)', 4400, 3, 'sofa', 0, 1, NULL, NULL),
('apa_mp_h_stn_sofacorn_09', 'Corner Sofa (Dark, Modern)', 5500, 3, 'sofa', 0, 1, NULL, NULL),
('apa_mp_h_str_shelffloorm_02', 'Floor Standing Shelf (Wood & Black)', 8000, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
('apa_mp_h_str_sideboardl_11', 'Low Sideboard (Dark Wood)', 10000, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
('apa_mp_h_str_sideboardl_13', 'Low Sideboard (White & Gray)', 12000, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
('apa_mp_h_str_sideboardl_14', 'Low Sideboard (White & Wood)', 11500, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
('apa_mp_h_tab_sidelrg_02', 'Modern Curved Chaise Lounger', 3500, 2, 'table', 1, 1, NULL, NULL),
('bkr_prop_biker_chairstrip_01', 'Leather Club Armchair (Brown)', 650, 3, 'chair', 1, 1, NULL, NULL),
('bkr_prop_biker_garage_locker_01', 'Open Biker Locker', 4200, 3, 'storage', 1, 1, 'wardrobe', NULL),
('bkr_prop_gunlocker_01a', 'Gun Locker Cabinet', 9200, 3, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
('ex_mp_h_off_sofa_003', 'Executive Sofa (Charcoal)', 3200, 3, 'sofa', 0, 1, NULL, NULL),
('ex_mp_h_off_sofa_02', 'Executive Sofa (Gray)', 3200, 3, 'sofa', 1, 1, NULL, NULL),
('ex_prop_exec_bed_01', 'Executive Bed (Beige Upholstery)', 1100, 3, 'bed', 0, 1, NULL, NULL),
('gr_prop_gr_rsply_crate04a', 'Green Crate', 7200, 3, 'storage', 1, 1, 'storage', '{"weight":15000,"slots":8}'),
('h4_mp_h_yacht_sofa_01', 'Yacht Sofa (White & Brown)', 7500, 3, 'sofa', 0, 1, NULL, NULL),
('h4_mp_h_yacht_strip_chair_01', 'Yacht Lounge Chair (White)', 1400, 3, 'chair', 1, 1, NULL, NULL),
('h4_prop_h4_glass_disp_01a', 'Glass Display Pedestal', 1000, 2, 'decorations', 1, 1, NULL, NULL),
('hei_heist_bed_double_08', 'Modern Double Bed (Dark Gray)', 3700, 3, 'bed', 0, 1, NULL, NULL),
('hei_heist_din_chair_02', 'Dining Chair (Red Plastic)', 350, 2, 'chair', 1, 1, NULL, NULL),
('hei_heist_stn_sofacorn_05', 'Corner Sofa (Dark Blue)', 3900, 3, 'sofa', 0, 1, NULL, NULL),
('hei_heist_stn_sofacorn_06', 'Corner Sofa (Green Cushions)', 3700, 3, 'sofa', 0, 1, NULL, NULL),
('hei_prop_yah_lounger', 'Rattan Lounger (Dark Frame)', 600, 3, 'chair', 1, 1, NULL, NULL),
('hei_prop_yah_seat_01', 'Rattan Chair (Single, Narrow)', 650, 2, 'chair', 1, 1, NULL, NULL),
('hei_prop_yah_seat_02', 'Rattan Chair (Wide Seat)', 800, 2, 'chair', 1, 1, NULL, NULL),
('hei_prop_yah_seat_03', 'Rattan Chair (Armrests)', 950, 3, 'chair', 1, 1, NULL, NULL),
('hei_prop_yah_table_01', 'Yacht Dining Table (Wooden)', 500, 1, 'table', 1, 1, NULL, NULL),
('hei_prop_yah_table_02', 'Yacht Table (With Cloth)', 550, 2, 'table', 1, 1, NULL, NULL),
('hei_prop_yah_table_03', 'Yacht Table (Blue Legs)', 1000, 3, 'table', 1, 1, NULL, NULL),
('m23_2_prop_m32_weaponcrate_01a', 'Weapon Wooden Crate', 6800, 2, 'storage', 1, 1, 'storage', '{"weight":8000,"slots":7}'),
('prop_airhockey_01', 'Air Hockey Table', 0, 3, 'recreation', 1, 1, NULL, NULL),
('prop_amp_01', 'Guitar Amplifier', 1200, 1, 'electronic', 1, 1, NULL, NULL),
('prop_armchair_01', 'Upholstered Armchair (Brown Fabric)', 650, 2, 'chair', 0, 1, NULL, NULL),
('prop_barbell_01', 'Dumbbell 30kg', 180, 1, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_02', 'Barbell 110kg', 770, 2, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_100kg', 'Barbell 100kg', 700, 2, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_10kg', 'Barbell 10kg', 200, 1, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_20kg', 'Barbell 20kg', 260, 1, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_30kg', 'Barbell 30kg', 330, 1, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_40kg', 'Barbell 40kg', 390, 2, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_50kg', 'Barbell 50kg', 440, 1, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_60kg', 'Barbell 60kg', 510, 2, 'recreation', 1, 1, NULL, NULL),
('prop_barbell_80kg', 'Barbell 80kg', 600, 2, 'recreation', 1, 1, NULL, NULL),
('prop_basketball_net', 'Basketball Hoop', 1850, 3, 'recreation', 1, 1, NULL, NULL),
('prop_bbq_1', 'BBQ', 4800, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bbq_3', 'Brick BBQ', 5500, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bbq_4', 'BBQ', 900, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bbq_5', 'BBQ', 4500, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_beach_fire', 'Beach Campfire', 300, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_beach_lilo_02', 'Inflatable Pool Mattress', 240, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_beach_parasol_05', 'Beach Parasol (Striped)', 400, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_beach_ring_01', 'Inflatable Swim Ring', 200, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_beach_sandcas_04', 'Sandcastle', 100, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_01a', 'Metal Bench (Classic)', 440, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_01b', 'Metal Bench (Classic Blue)', 460, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_01c', 'Metal Bench (Green)', 420, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_02', 'Metal Park Bench', 400, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_03', 'Industrial Metal Bench', 550, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_04', 'Wooden Bench', 850, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_06', 'Garden Bench (Slatted)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_07', 'Minimalist Park Bench', 500, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_08', 'Wooden Bench (Concrete legs)', 950, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_10', 'Bus Stop Bench', 400, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bench_11', 'Heavy Duty Bench', 500, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_beware_dog_sign', 'Dog Sign', 130, 1, 'decorations', 1, 0, NULL, NULL),
('prop_bin_01a', 'Standard Trash Can', 180, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_02a', 'Trash Can (Blue)', 120, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_03a', 'Black Garbage Bin', 10, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_04a', 'Commercial Trash Bin (Closed)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_05a', 'Dumpster Bin (Blue)', 280, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_06a', 'Industrial Garbage Bin', 180, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_07a', 'Metal Trash Can (Empty)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_07b', 'Metal Trash Can (Closed)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_07c', 'Trash Can (Half-closed)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_07d', 'Graffiti Trash Can', 200, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_08a', 'Tall Public Bin', 300, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_08open', 'Tall Public Bin (Open)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_09a', 'Tall Trash Can (With Lid)', 80, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_10a', 'Bin (Dark Blue)', 200, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_10b', 'Bin (Red)', 200, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_11a', 'Street Bin (Yellow)', 160, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_11b', 'Street Bin (Green)', 160, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_12a', 'City Trash Can (Metal Base)', 400, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_delpiero', 'Del Perro Promenade Trash Bin', 500, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_bin_delpiero_b', 'Del Perro Trash Bin (Decorative)', 400, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_cabinet_01', 'White Cabinet (Tall, Drawers)', 7000, 2, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
('prop_cabinet_02b', 'Filing Cabinet (3 Drawers, Beige)', 6000, 2, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
('prop_cctv_cam_04c', 'CCTV Camera (Ceiling Dome)', 12000, 1, 'electronic', 1, 1, NULL, NULL),
('prop_cctv_cam_05a', 'CCTV Camera (Ceiling Tube)', 13000, 1, 'electronic', 1, 1, NULL, NULL),
('prop_cctv_cam_06a', 'CCTV Camera (Wall Box)', 14000, 1, 'electronic', 1, 1, NULL, NULL),
('prop_chair_01a', 'Metal Chair (Blue Frame)', 250, 2, 'chair', 1, 1, NULL, NULL);
INSERT INTO `houses_furniture_list` (`model`, `label`, `price`, `deliverySize`, `tag`, `isOutdoor`, `isIndoor`, `interactableName`, `metadata`) VALUES
('prop_chair_01b', 'Plastic Chair (Worn Red)', 280, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_02', 'Wicker Chair (Dark)', 380, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_03', 'Antique Dining Chair (Round Back)', 220, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_04a', 'Modern Chair (Striped Back)', 740, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_04b', 'Modern Chair (Flat Back)', 700, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_05', 'Classic Wicker Chair', 470, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_06', 'Dining Chair (Dark Red)', 290, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_07', 'Vintage Wooden Chair', 220, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_08', 'Plastic Chair (White Legs)', 200, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_09', 'Rattan Chair (Green Weave)', 300, 2, 'chair', 1, 1, NULL, NULL),
('prop_chair_10', 'Ornate Armchair (Vintage)', 300, 2, 'chair', 1, 1, NULL, NULL),
('prop_chateau_chair_01', 'Antique Chateau Armchair', 290, 2, 'chair', 1, 1, NULL, NULL),
('prop_clown_chair', 'Circus-Style Wooden Chair', 190, 1, 'chair', 1, 1, NULL, NULL),
('prop_copier_01', 'Office Copier (Open Tray)', 700, 3, 'electronic', 0, 1, NULL, NULL),
('prop_couch_01', 'Two-Seat Sofa (Pillows)', 1500, 3, 'sofa', 1, 0, NULL, NULL),
('prop_couch_03', 'Rustic Couch (Beige Cushions)', 1300, 3, 'sofa', 1, 0, NULL, NULL),
('prop_couch_lg_02', 'Modern Couch (Wood Trim)', 2500, 3, 'sofa', 1, 1, NULL, NULL),
('prop_couch_lg_05', 'Fabric Couch (Gray/Brown)', 2700, 3, 'sofa', 1, 0, NULL, NULL),
('prop_couch_lg_06', 'Vintage Couch (Red/Brown)', 1700, 3, 'sofa', 1, 0, NULL, NULL),
('prop_couch_lg_07', 'Couch with Pillows (Gray/Orange)', 2900, 3, 'sofa', 0, 1, NULL, NULL),
('prop_couch_lg_08', 'Modern Couch (Brown/Gray)', 4100, 3, 'sofa', 0, 1, NULL, NULL),
('prop_couch_sm1_07', 'L-Shaped Sofa (Left Side)', 490, 2, 'sofa', 0, 1, NULL, NULL),
('prop_couch_sm2_07', 'L-Shaped Sofa (Right Side)', 490, 2, 'sofa', 0, 1, NULL, NULL),
('prop_couch_sm_02', 'Compact Couch (Brown Fabric)', 720, 2, 'sofa', 1, 1, NULL, NULL),
('prop_couch_sm_05', 'Compact Couch (Beige Fabric)', 900, 3, 'sofa', 1, 1, NULL, NULL),
('prop_couch_sm_06', 'Compact Sofa (Gray)', 700, 3, 'sofa', 1, 1, NULL, NULL),
('prop_couch_sm_07', 'Vintage Leather Sofa', 2000, 3, 'sofa', 1, 1, NULL, NULL),
('prop_cs_keyboard_01', 'Keyboard (Black)', 480, 1, 'electronic', 1, 1, NULL, NULL),
('prop_cs_tv_stand', 'TV Stand with Screen', 2000, 3, 'electronic', 1, 1, NULL, NULL),
('prop_dart_bd_01', 'Dartboard (Wood Backing)', 400, 1, 'recreation', 1, 1, NULL, NULL),
('prop_dart_bd_cab_01', 'Dartboard with Cabinet', 550, 2, 'recreation', 1, 1, NULL, NULL),
('prop_doghouse_01', 'Wooden Doghouse', 750, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_dyn_pc', 'Desktop Computer (Tower)', 2000, 1, 'electronic', 0, 1, NULL, NULL),
('prop_exer_bike_01', 'Exercise Bike (Stationary)', 1600, 3, 'recreation', 1, 1, NULL, NULL),
('prop_fan_01', 'Oscillating Fan (Floor)', 400, 2, 'electronic', 1, 1, NULL, NULL),
('prop_fax_01', 'Office Fax Machine', 400, 1, 'electronic', 0, 1, NULL, NULL),
('prop_fbi3_coffee_table', 'Modern Coffee Table (White Frame)', 1200, 1, 'table', 1, 1, NULL, NULL),
('prop_ff_shelves_01', 'Warehouse Shelving Unit (Metal)', 10000, 3, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
('prop_fib_ashtray_01', 'FIB Ashtray (Wall-Mounted)', 25, 1, 'decorations', 1, 1, NULL, NULL),
('prop_flamingo', 'Pink Flamingo (Lawn Ornament)', 400, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_folder_02', 'Magazine Holder (Black)', 40, 1, 'decorations', 1, 1, NULL, NULL),
('prop_foodprocess_01', 'Blender / Food Processor', 170, 1, 'kitchen', 0, 1, NULL, NULL),
('prop_fountain2', 'Stone Fountain (Round)', 8500, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_fridge_03', 'Tall Fridge (Closed)', 8500, 3, 'kitchen', 0, 1, 'storage', '{"weight":8000,"slots":8}'),
('prop_game_clock_01', 'Wall Clock (White Face)', 100, 1, 'decorations', 0, 1, NULL, NULL),
('prop_game_clock_02', 'Wall Clock (Black Face)', 120, 1, 'decorations', 0, 1, NULL, NULL),
('prop_gazebo_01', 'Gazebo Tent (Open Sides)', 3800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_gazebo_02', 'Gazebo Tent (Side Walls)', 3800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_gazebo_03', 'Gazebo Tent (No Walls)', 3800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_gc_chair02', 'Basic Chair (Plastic Seat)', 195, 2, 'chair', 1, 1, NULL, NULL),
('prop_ghettoblast_01', 'Boombox Radio (Retro)', 1500, 1, 'electronic', 1, 1, NULL, NULL),
('prop_gnome1', 'Garden Gnome (Smiling)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_gnome2', 'Garden Gnome (Lantern)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_gnome3', 'Garden Gnome (Digging)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_gravestones_10a', 'Gravestone Statue (Angel Wings)', 6000, 3, 'decorations', 1, 0, NULL, NULL),
('prop_handdry_01', 'Wall Cabinet (White, Small)', 60, 1, 'decorations', 1, 1, NULL, NULL),
('prop_hottub2', 'Wooden Hot Tub (Lid Closed)', 9000, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_inout_tray_02', 'Stacked Document Trays (3x)', 80, 1, 'decorations', 1, 1, NULL, NULL),
('prop_kayak_01b', 'Inflatable Kayak (Yellow)', 400, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_kettle', 'Electric Kettle (Silver)', 140, 1, 'kitchen', 0, 1, NULL, NULL),
('prop_keyboard_01a', 'Keyboard (White)', 480, 1, 'electronic', 1, 1, NULL, NULL),
('prop_kitch_juicer', 'Electric Juicer', 200, 1, 'kitchen', 0, 1, NULL, NULL),
('prop_kitch_pot_fry', 'Frying Pan (Shallow)', 60, 1, 'kitchen', 1, 1, NULL, NULL),
('prop_kitch_pot_lrg2', 'Cooking Pot (Large)', 80, 1, 'kitchen', 1, 1, NULL, NULL),
('prop_knife', 'Kitchen Knife (Used)', 50, 1, 'kitchen', 1, 1, NULL, NULL),
('prop_laptop_01a', 'Laptop (Open, Green Wallpaper)', 3200, 1, 'electronic', 1, 1, 'device', NULL),
('prop_ld_farm_table01', 'Low Farmhouse Table (Dark Wood)', 1500, 3, 'table', 1, 1, NULL, NULL),
('prop_ld_farm_table02', 'Low Farm Table (Dark Wood)', 1400, 2, 'table', 1, 1, NULL, NULL),
('prop_lime_jar', 'Jar of Lime', 35, 1, 'kitchen', 1, 1, NULL, NULL),
('prop_micro_01', 'Microwave (Basic, White)', 850, 1, 'electronic', 0, 1, NULL, NULL),
('prop_micro_02', 'Microwave (Digital, White)', 950, 1, 'electronic', 0, 1, NULL, NULL),
('prop_micro_04', 'Microwave (Wooden Casing)', 800, 1, 'electronic', 0, 1, NULL, NULL),
('prop_monitor_01c', 'Monitor (Windows XP Style)', 2000, 1, 'electronic', 0, 1, 'device', NULL),
('prop_monitor_01d', 'Monitor (Gameshow Display)', 2200, 1, 'electronic', 0, 1, 'device', NULL),
('prop_monitor_li', 'Monitor (Lifeinvader UI)', 2200, 1, 'electronic', 0, 1, 'device', NULL),
('prop_monitor_w_large', 'Wide Office Monitor', 3100, 1, 'electronic', 0, 1, 'device', NULL),
('prop_mouse_02', 'Mouse (Standard, Right)', 90, 1, 'electronic', 0, 1, NULL, NULL),
('prop_muscle_bench_01', 'Workout Bench (Flat)', 600, 2, 'recreation', 1, 1, NULL, NULL),
('prop_muscle_bench_03', 'Workout Bench (Inclined)', 1200, 3, 'recreation', 1, 1, NULL, NULL),
('prop_muscle_bench_05', 'Workout Machine (Arms & Pull)', 1500, 3, 'recreation', 1, 1, NULL, NULL),
('prop_office_desk_01', 'Office Desk (Drawers, Gray)', 1850, 2, 'table', 1, 1, NULL, NULL),
('prop_office_phone_tnt', 'Office Telephone (TNT Model)', 200, 1, 'electronic', 0, 1, NULL, NULL),
('prop_off_chair_01', 'Office Chair (High Back)', 650, 2, 'chair', 1, 1, NULL, NULL),
('prop_off_chair_03', 'Office Chair (Padded, Gray)', 300, 2, 'chair', 1, 1, NULL, NULL),
('prop_off_chair_04', 'Office Chair (Worn Fabric)', 300, 2, 'chair', 1, 1, NULL, NULL),
('prop_off_chair_04b', 'Office Chair (Low Back, Gray)', 350, 2, 'chair', 1, 1, NULL, NULL),
('prop_off_chair_05', 'Office Chair (Mesh Armrests)', 450, 2, 'chair', 1, 1, NULL, NULL),
('prop_old_deck_chair', 'Folding Lounge Chair (Blue)', 160, 2, 'chair', 1, 1, NULL, NULL),
('prop_old_wood_chair', 'Wooden Armchair (Gray, Aged)', 160, 2, 'chair', 1, 1, NULL, NULL),
('prop_old_wood_chair_lod', 'Old Wooden Chair (LOD)', 180, 2, 'chair', 1, 1, NULL, NULL),
('prop_palm_med_01a', 'Palm Tree (Tall, Full)', 3250, 3, 'plant', 1, 0, NULL, NULL),
('prop_palm_med_01b', 'Palm Tree (Tall, Curved)', 3100, 3, 'plant', 1, 0, NULL, NULL),
('prop_palm_med_01c', 'Palm Tree (Medium Height, Wide)', 3000, 3, 'plant', 1, 0, NULL, NULL),
('prop_palm_med_01d', 'Palm Tree (Leaning Right)', 2300, 3, 'plant', 1, 0, NULL, NULL),
('prop_palm_sm_01a', 'Palm Tree (Small Decorative)', 3000, 3, 'plant', 1, 0, NULL, NULL),
('prop_palm_sm_01d', 'Palm Tree (Small, Dense)', 2400, 3, 'plant', 1, 0, NULL, NULL),
('prop_palm_sm_01e', 'Palm Tree (Small, Thin)', 3000, 3, 'plant', 1, 0, NULL, NULL),
('prop_palm_sm_01f', 'Palm Tree (Small, Thick)', 2800, 3, 'plant', 1, 0, NULL, NULL),
('prop_parasol_01', 'Parasol (Light Gray Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_01b_lod', 'Parasol (Dark Base, Lod Style)', 800, 3, 'outdoor', 1, 0, NULL, NULL);
INSERT INTO `houses_furniture_list` (`model`, `label`, `price`, `deliverySize`, `tag`, `isOutdoor`, `isIndoor`, `interactableName`, `metadata`) VALUES
('prop_parasol_01_b', 'Parasol (Dark Blue Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_01_c', 'Parasol (Brown, Weathered)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_01_lod', 'Parasol (Light Gray, Lod Style)', 850, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_02', 'Parasol (White, Tilted)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_02_b', 'Parasol (Green Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_02_c', 'Parasol (Dark Blue Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_03', 'Parasol (Blue, Wide)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_03_b', 'Parasol (Yellow with Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_03_c', 'Parasol (Green with Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_04c', 'Parasol (Red/White Sprunk Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_parasol_04d', 'Parasol (Green/White Sprunk Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_patio_lounger1', 'Patio Lounger (Beige Cushion)', 900, 3, 'chair', 1, 1, NULL, NULL),
('prop_patio_lounger1b', 'Patio Lounger (No Cushion)', 800, 2, 'chair', 1, 1, NULL, NULL),
('prop_patio_lounger1_table', 'Patio Table (Wooden)', 900, 1, 'table', 1, 1, NULL, NULL),
('prop_patio_lounger_2', 'Green Patio Lounger (Foldable)', 800, 3, 'chair', 1, 1, NULL, NULL),
('prop_patio_lounger_3', 'Patio Lounger (White)', 500, 3, 'chair', 1, 1, NULL, NULL),
('prop_pc_02a', 'Old PC Tower (Beige)', 1600, 1, 'electronic', 0, 1, NULL, NULL),
('prop_picnictable_01', 'Wooden Picnic Table (Standard)', 680, 3, 'table', 1, 1, NULL, NULL),
('prop_picnictable_01_lod', 'Wooden Picnic Table (LOD)', 500, 3, 'table', 1, 1, NULL, NULL),
('prop_picnictable_02', 'Wooden Picnic Table (Red Accents)', 900, 3, 'table', 1, 1, NULL, NULL),
('prop_plant_interior_05a', 'Rectangular Interior Planter', 600, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_01a', 'Indoor Plant (Short, Round Pot)', 360, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_01b', 'Indoor Plant (Tall, Brown Pot)', 340, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_02a', 'Topiary Ball (Square Pot)', 420, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_02b', 'Topiary Ball (Round Pot)', 460, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_03a', 'Indoor Fern (Stone Pot)', 330, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_03b', 'Indoor Plant (Tall, White Pot)', 285, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_03c', 'Indoor Plant (Pointed, Tall)', 250, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_04a', 'Wide Indoor Plant (Low Pot)', 310, 2, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_04b', 'Indoor Bush (Flat Base)', 340, 2, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_04c', 'Leafy Plant (Round Pot)', 120, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_05a', 'Wicker Planter with Flowers', 590, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_05b', 'Basket Plant (Rectangular)', 400, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_06a', 'Rectangular Planter (Tall Grass)', 550, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_06b', 'Planter with Dense Shrub', 700, 3, 'plant', 1, 1, NULL, NULL),
('prop_plant_int_06c', 'Boxwood Hedge Planter', 500, 3, 'plant', 1, 1, NULL, NULL),
('prop_pooltable_02', 'Modern Pool Table (Gray Trim)', 3300, 3, 'recreation', 1, 1, NULL, NULL),
('prop_pooltable_3b', 'Pool Table (Purple)', 3600, 3, 'recreation', 1, 1, NULL, NULL),
('prop_portable_hifi_01', 'Portable Hi-Fi (Boombox)', 330, 1, 'electronic', 1, 1, NULL, NULL),
('prop_pot_03', 'Cooking Pot (Medium Size)', 60, 1, 'kitchen', 1, 1, NULL, NULL),
('prop_pot_plant_01a', 'Indoor Plant (White Pot, Small)', 200, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_01b', 'Indoor Plant (Dark Pot, Spiked Leaves)', 280, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_01c', 'Indoor Plant (Tall, Curved Leaves)', 290, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_01d', 'Fan Palm (Short, Black Pot)', 340, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_01e', 'Fan Palm (Small, Gray Pot)', 300, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_02a', 'Round Pot with Shrub (Stone)', 390, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_02b', 'Planter with Flowers (Round, Tall)', 450, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_02c', 'Planter with Pink Flowers (Round)', 450, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_02d', 'Small Shrub in Round Pot', 350, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_03a', 'Cone Topiary (White Pot)', 550, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_03b', 'Shrub in Terracotta Pot', 480, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_03c', 'Topiary (Pedestal Pot)', 430, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_04a', 'Window Box Planter (Shrubs)', 365, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_04b', 'Ornamental Plant (Yellow Pot)', 620, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_04c', 'Ornamental Palm (Wide Pot)', 500, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_05a', 'Long Thin Plant (White Base)', 220, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_05b', 'Tall Cone Topiary (Gray Pot)', 530, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_05c', 'Rectangular Marble Planter', 850, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_05d', 'Round Stone Planter (Decorative)', 800, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_05d_l1', 'Stone Planter with Flowers', 900, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_6a', 'Hanging Fern Basket', 600, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_bh1', 'Small Bush in Ceramic Pot', 330, 3, 'plant', 1, 1, NULL, NULL),
('prop_pot_plant_inter_03a', 'Indoor Tall Plant (Minimalist)', 360, 3, 'plant', 1, 1, NULL, NULL),
('prop_printer_01', 'Office Printer (Closed Lid)', 450, 1, 'electronic', 0, 1, NULL, NULL),
('prop_proxy_chateau_table', 'Wooden Round Table (Chateau Style)', 800, 3, 'table', 1, 1, NULL, NULL),
('prop_punch_bag_l', 'Punching Bag (Hanging)', 1800, 2, 'recreation', 1, 1, NULL, NULL),
('prop_recyclebin_01a', 'Recycle Bin (Blue)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_recyclebin_02a', 'Recycle Bin (Red – Mixed Plastic)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_recyclebin_02b', 'Recycle Bin (Yellow – Cans Only)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_recyclebin_03_a', 'Classic Bin', 200, 2, 'outdoor', 1, 0, NULL, NULL),
('prop_rub_binbag_01', 'Black Garbage Bag (Full)', 10, 2, 'decorations', 1, 1, NULL, NULL),
('prop_rub_cabinet02', 'Wooden Shelf (Open, Aged)', 6100, 3, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
('prop_rub_matress_01', 'Mattress (Old, Dirty)', 750, 2, 'bed', 1, 1, NULL, NULL),
('prop_rub_table_01', 'Old Wooden Table (Worn)', 350, 2, 'table', 1, 1, NULL, NULL),
('prop_rub_table_02', 'Rustic Wooden Table (Damaged)', 310, 3, 'table', 1, 1, NULL, NULL),
('prop_rus_olive', 'Bushy Olive Shrub', 430, 3, 'plant', 1, 1, NULL, NULL),
('prop_rus_olive_l2', 'Olive Tree (Large)', 800, 3, 'plant', 1, 0, NULL, NULL),
('prop_rus_olive_wint', 'Winter Olive Tree', 2200, 3, 'plant', 1, 0, NULL, NULL),
('prop_sapling_break_01', 'Young Sapling Tree (Thin)', 2100, 3, 'plant', 1, 0, NULL, NULL),
('prop_sapling_break_02', 'Tall Sapling (Pointed)', 2400, 2, 'plant', 1, 1, NULL, NULL),
('prop_shower_rack_01', 'Shower Rack (3 Shelves)', 80, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_shrub_rake', 'Garden Rake (Green)', 90, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_sink_02', 'Metal Sink (Wall Mounted)', 300, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_sink_05', 'Bathroom Sink (Rounded)', 280, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_sink_06', 'Bathroom Sink (Tall Pedestal)', 250, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_skid_chair_01', 'Camping Chair (Dark Green)', 430, 2, 'chair', 1, 1, NULL, NULL),
('prop_skid_chair_02', 'Camping Chair (Blue Fabric)', 430, 2, 'chair', 1, 1, NULL, NULL),
('prop_skid_chair_03', 'Camping Chair (Plaid)', 430, 2, 'chair', 1, 1, NULL, NULL),
('prop_skid_tent_01', 'Camping Tent (Folded)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
('prop_soap_disp_01', 'Wall Soap Dispenser', 220, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_sol_chair', 'Classic Armchair (Leather, Worn)', 1650, 3, 'chair', 1, 1, NULL, NULL),
('prop_speaker_01', 'Speaker Panel (Vertical, LED)', 1450, 1, 'electronic', 0, 1, NULL, NULL),
('prop_speaker_02', 'Tall Wooden Speaker (Hi-Fi)', 1200, 1, 'electronic', 0, 1, NULL, NULL),
('prop_speaker_06', 'Large Black Speaker', 2000, 1, 'electronic', 0, 1, NULL, NULL),
('prop_speaker_07', 'Party Speaker (Dual)', 550, 1, 'electronic', 1, 1, NULL, NULL),
('prop_speedball_01', 'Speedball Lamp (Modern)', 1400, 2, 'recreation', 1, 1, NULL, NULL),
('prop_sponge_01', 'Cleaning Sponge (Yellow)', 20, 1, 'decorations', 1, 1, NULL, NULL),
('prop_sports_clock_01', 'Wall Clock (Sport Design)', 130, 1, 'decorations', 0, 1, NULL, NULL),
('prop_stickbfly', 'Butterfly Decoration (Purple)', 90, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_stickhbird', 'Bird Decoration (Small, Brown)', 90, 1, 'outdoor', 1, 0, NULL, NULL);
INSERT INTO `houses_furniture_list` (`model`, `label`, `price`, `deliverySize`, `tag`, `isOutdoor`, `isIndoor`, `interactableName`, `metadata`) VALUES
('prop_stoneshroom1', 'Mushroom Decoration (Purple Glow)', 120, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_stoneshroom2', 'Mushroom Decoration (Blue Glow)', 120, 1, 'outdoor', 1, 0, NULL, NULL),
('prop_stool_01', 'Bar Stool (Metal)', 280, 1, 'chair', 1, 1, NULL, NULL),
('prop_suitcase_01', 'Suitcase (Black)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
('prop_suitcase_01b', 'Suitcase (Brown)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
('prop_suitcase_01c', 'Suitcase (Red)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
('prop_suitcase_01d', 'Suitcase (Dark Gray)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
('prop_suitcase_02', 'Double Suitcase (Stacked)', 3500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
('prop_suitcase_03', 'Double Suitcase (Red + Black)', 3500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":3}'),
('prop_suitcase_03b', 'Double Suitcase (Black)', 3500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":3}'),
('prop_tablesmall_01', 'Low Wooden Table (Small)', 2000, 2, 'table', 1, 1, NULL, NULL),
('prop_table_01', 'Coffee Table (Wooden)', 3400, 3, 'table', 1, 1, NULL, NULL),
('prop_table_01_chr_a', 'Wooden Chair (With Armrests)', 350, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_01_chr_b', 'Wooden Chair (No Armrests)', 320, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_02', 'Round Table (Wood + Iron Base)', 1200, 3, 'table', 1, 1, NULL, NULL),
('prop_table_02_chr', 'Wooden Chair (Dark Wood)', 300, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_03', 'Plastic Table (White)', 950, 3, 'table', 1, 1, NULL, NULL),
('prop_table_03b', 'Plastic Table (Square, White)', 600, 3, 'table', 1, 1, NULL, NULL),
('prop_table_03b_chr', 'Plastic Chair (Wide Back, White)', 220, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_03b_cs', 'Plastic Table (Square, White)', 600, 3, 'table', 1, 1, NULL, NULL),
('prop_table_03_chr', 'Plastic Chair (Armrest, White)', 220, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_04', 'Dining Bench (Dark Frame)', 3000, 3, 'table', 1, 1, NULL, NULL),
('prop_table_04_chr', 'Dining Chair (Metal Frame)', 380, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_05', 'Round Dining Table (Wicker)', 720, 3, 'table', 1, 1, NULL, NULL),
('prop_table_05_chr', 'Wicker Chair (Dining)', 330, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_06', 'Modern Dining Table (Metal Legs)', 1400, 3, 'table', 1, 1, NULL, NULL),
('prop_table_06_chr', 'Chair (Thin Metal Frame)', 650, 2, 'chair', 1, 1, NULL, NULL),
('prop_table_07', 'Round Table with Pole', 620, 2, 'table', 1, 1, NULL, NULL),
('prop_table_08', 'Old Wooden Table with Cover', 500, 3, 'table', 1, 1, NULL, NULL),
('prop_table_para_comb_01', 'Parasol Table (Wood, Red Canopy)', 1200, 3, 'table', 1, 1, NULL, NULL),
('prop_table_para_comb_03', 'Parasol Table (Blue Canopy)', 1200, 3, 'table', 1, 1, NULL, NULL),
('prop_table_para_comb_04', 'Parasol Table (Gray Fabric)', 1300, 3, 'table', 1, 1, NULL, NULL),
('prop_table_tennis', 'Table Tennis Table (Foldable)', 2100, 3, 'table', 1, 1, NULL, NULL),
('prop_toaster_01', 'Toaster (Stainless)', 400, 1, 'kitchen', 0, 1, NULL, NULL),
('prop_toaster_02', 'Toaster (White)', 330, 1, 'kitchen', 0, 1, NULL, NULL),
('prop_toilet_01', 'Toilet (Standard)', 350, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_toilet_02', 'Toilet (Modern)', 500, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_toilet_brush_01', 'Toilet Brush (Holder)', 25, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_toilet_soap_02', 'Toilet Soap (With Dish)', 30, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_toilet_soap_04', 'Soap Dispenser (Pink)', 50, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_toothpaste_01', 'Toothpaste Tube', 20, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_towel_01', 'Towel Stack (White)', 40, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_trev_tv_01', 'CRT TV (Wooden Frame)', 140, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_01', 'TV (Black Screen)', 680, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_02', 'TV', 550, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_03', 'CRT TV (Dark Gray)', 150, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_04', 'CRT TV (Retro, Gray)', 120, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_05', 'Vintage TV (Antenna)', 700, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_06', 'CRT TV (Angled Edges)', 200, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_07', 'CRT TV (Beveled Frame)', 180, 1, 'electronic', 1, 1, NULL, NULL),
('prop_tv_cabinet_03', 'TV Cabinet (Open Shelves)', 6900, 2, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":10}'),
('prop_tv_cabinet_04', 'TV Cabinet (Bookshelf Style)', 6400, 2, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":10}'),
('prop_tv_cabinet_05', 'TV Cabinet (Curved Front)', 6200, 2, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
('prop_tv_flat_01', 'Flat TV (Modern, On Stand)', 3700, 2, 'electronic', 0, 1, NULL, NULL),
('prop_tv_flat_02', 'Flat TV (Modern, Wide)', 3000, 1, 'electronic', 0, 1, NULL, NULL),
('prop_tv_flat_02b', 'Flat TV (Wide, Black Frame)', 1300, 1, 'electronic', 0, 1, NULL, NULL),
('prop_tv_flat_03', 'Flat TV (Modern Stand)', 1500, 1, 'electronic', 0, 1, NULL, NULL),
('prop_tv_flat_03b', 'Flat TV (Stand, No Logo)', 4000, 1, 'electronic', 0, 1, NULL, NULL),
('prop_tv_flat_michael', 'Flat TV (Michael''s Room)', 3800, 1, 'electronic', 0, 1, NULL, NULL),
('prop_tv_stand_01', 'TV Stand (Trust Poster)', 2200, 3, 'electronic', 1, 1, NULL, NULL),
('prop_tv_test', 'Test TV (Boxy, Placeholder)', 900, 1, 'electronic', 1, 1, NULL, NULL),
('prop_t_sofa_02', 'Double Bed (White Frame)', 2100, 3, 'bed', 1, 1, NULL, NULL),
('prop_ven_market_table1', 'Market Table (Foldable)', 1300, 2, 'table', 1, 1, NULL, NULL),
('prop_waiting_seat_01', 'Waiting Seat (Brown Leather)', 500, 2, 'chair', 1, 1, NULL, NULL),
('prop_wall_light_06a', 'Ceiling Light (Glass Dome)', 500, 1, 'light', 1, 1, NULL, NULL),
('prop_washer_02', 'Washing Machine (Modern)', 2400, 2, 'electronic', 0, 1, NULL, NULL),
('prop_washer_03', 'Washing Machine (Vintage)', 2000, 2, 'electronic', 0, 1, NULL, NULL),
('prop_watercooler', 'Water Cooler (Plastic Jug)', 1100, 1, 'kitchen', 1, 1, NULL, NULL),
('prop_weight_bench_02', 'Weight Bench (Barbell)', 1900, 3, 'recreation', 1, 1, NULL, NULL),
('prop_weight_rack_02', 'Weight Rack (Dumbbells)', 2400, 3, 'recreation', 1, 1, NULL, NULL),
('prop_weight_squat', 'Squat Rack (Weights)', 1100, 3, 'recreation', 1, 1, NULL, NULL),
('prop_w_fountain_01', 'Public Sink (Stainless, Wide)', 180, 1, 'bathroom', 0, 1, NULL, NULL),
('prop_yacht_table_01', 'Yacht Table (Dark Wicker)', 640, 1, 'table', 1, 1, NULL, NULL),
('prop_yacht_table_02', 'Yacht Table (Gray Wicker)', 550, 2, 'table', 1, 1, NULL, NULL),
('prop_yacht_table_03', 'Yacht Table (Black Wicker)', 1000, 3, 'table', 1, 1, NULL, NULL),
('prop_yaught_chair_01', 'Yacht Chair (Single, Black)', 850, 2, 'chair', 1, 1, NULL, NULL),
('prop_yaught_sofa_01', 'Yacht Sofa (2-Seat, Black)', 1900, 3, 'sofa', 1, 1, NULL, NULL),
('p_dinechair_01_s', 'Ornate Wooden Chair (Carved)', 400, 2, 'chair', 1, 1, NULL, NULL),
('p_lestersbed_s', 'Worn Wooden Bed (Blanket)', 1500, 3, 'bed', 0, 1, NULL, NULL),
('p_new_j_counter_03', 'Store Counter', 9000, 2, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
('p_v_43_safe_s', 'Vault Safe (Industrial)', 40000, 3, 'storage', 1, 1, 'safe', '{"weight":30000,"slots":12}'),
('sf_mp_h_yacht_armchair_03', 'Yacht Armchair (White)', 1100, 2, 'chair', 1, 1, NULL, NULL),
('sf_prop_sf_bed_dog_01a', 'Dog Bed (Grey)', 340, 2, 'decorations', 0, 1, NULL, NULL),
('sf_prop_sf_bed_dog_01b', 'Dog Bed (Brown)', 330, 2, 'decorations', 0, 1, NULL, NULL),
('sum_mp_h_yacht_bed_01', 'Yacht Bed (Single, Brown)', 3600, 3, 'bed', 0, 1, NULL, NULL),
('sum_mp_h_yacht_bed_02', 'Yacht Bed (Double, Gray)', 4000, 3, 'bed', 0, 1, NULL, NULL),
('v_club_officechair', 'Office Chair (Boss Style)', 950, 2, 'chair', 1, 1, NULL, NULL),
('v_club_roc_eq1', 'Club Speaker (Wall Mount 1)', 300, 1, 'electronic', 1, 1, NULL, NULL),
('v_club_roc_eq2', 'Club Speaker (Wall Mount 2)', 450, 1, 'electronic', 1, 1, NULL, NULL),
('v_club_vu_bear', 'Teddy Bear (Pink, Plush)', 110, 1, 'recreation', 1, 1, NULL, NULL),
('v_corp_bk_chair3', 'Desk Chair (Gray, No Arms)', 200, 2, 'chair', 1, 1, NULL, NULL),
('v_corp_cd_chair', 'Desk Chair (Red)', 240, 1, 'chair', 1, 1, NULL, NULL),
('v_corp_offchair', 'Office Chair (Slim Back)', 800, 2, 'chair', 1, 1, NULL, NULL),
('v_ilev_liconftable_sml', 'Coffee Table (Modern, Black)', 8000, 3, 'table', 1, 1, NULL, NULL),
('v_ilev_m_sofa', 'L-Shaped Sofa (Modern)', 4500, 3, 'sofa', 1, 1, NULL, NULL),
('v_ind_rc_lowtable', 'Wooden Coffee Table (Low)', 800, 1, 'table', 1, 1, NULL, NULL),
('v_med_fabricchair1', 'Fabric Armchair (Green)', 590, 2, 'chair', 1, 1, NULL, NULL),
('v_res_cakedome', 'Decorative Cake Dome (Glass)', 75, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_d_bed', 'Iron Bed (Red Floral)', 1300, 3, 'bed', 0, 1, NULL, NULL),
('v_res_fh_bedsideclock', 'Alarm Clock (Black/White)', 100, 1, 'decorations', 0, 1, NULL, NULL);
INSERT INTO `houses_furniture_list` (`model`, `label`, `price`, `deliverySize`, `tag`, `isOutdoor`, `isIndoor`, `interactableName`, `metadata`) VALUES
('v_res_foodjara', 'Food Jar (Chilli)', 45, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_foodjarb', 'Food Jar (Rice)', 40, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_fridgemodsml', 'Fridge (Double Door, Water Dispenser)', 9900, 3, 'kitchen', 0, 1, 'storage', '{"weight":8000,"slots":8}'),
('v_res_mbath', 'Bathtub (Modern Oval)', 600, 3, 'bathroom', 0, 1, NULL, NULL),
('v_res_mbbed', 'Double Bed (Red Blanket)', 1800, 3, 'bed', 0, 1, NULL, NULL),
('v_res_mbdresser', 'Dresser (Ornate Wood)', 3100, 3, 'table', 1, 1, NULL, NULL),
('v_res_mbsink', 'Bathroom Sink (Wall Mount)', 400, 1, 'bathroom', 0, 1, NULL, NULL),
('v_res_mconsolemod', 'TV Console (Ornate Wood)', 5500, 3, 'storage', 1, 1, 'storage', '{"weight":20000,"slots":15}'),
('v_res_mdbed', 'Double Bed (Red Blanket)', 2300, 3, 'bed', 0, 1, NULL, NULL),
('v_res_mflowers', 'Flowers in Vase (White & Pink)', 520, 2, 'plant', 1, 1, NULL, NULL),
('v_res_mknifeblock', 'Knife Block (Wood)', 110, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_mmug', 'Mug (Stoneware)', 20, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_monitorsquare', 'Monitor (Square)', 2000, 1, 'electronic', 0, 1, 'device', NULL),
('v_res_monitorwidelarge', 'Monitor (Wide)', 3000, 1, 'electronic', 0, 1, 'device', NULL),
('v_res_mousemat', 'Mouse with Mat', 110, 1, 'electronic', 0, 1, NULL, NULL),
('v_res_mplatesml', 'Dinner Plate (Blue Border)', 20, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_msonbed', 'Single Bed (Dark, Unmade)', 1700, 3, 'bed', 0, 1, NULL, NULL),
('v_res_m_armoire', 'Armoire (Classic, Closed)', 7000, 3, 'storage', 1, 1, 'wardrobe', NULL),
('v_res_m_armoirmove', 'Armoire (Single, Moveable)', 6200, 3, 'storage', 1, 1, 'wardrobe', NULL),
('v_res_m_l_chair1', 'Armchair (Vintage, Orange)', 640, 2, 'chair', 1, 1, NULL, NULL),
('v_res_paperfolders', 'Stack of Folders', 45, 1, 'decorations', 1, 1, NULL, NULL),
('v_res_pcheadset', 'PC Headset (Lying)', 190, 1, 'electronic', 0, 1, NULL, NULL),
('v_res_pcspeaker', 'Tower Speaker (Standing)', 300, 1, 'electronic', 0, 1, NULL, NULL),
('v_res_pctower', 'PC Tower (Black)', 2000, 1, 'electronic', 0, 1, NULL, NULL),
('v_res_pestle', 'Mortar and Pestle (Stone)', 50, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_printer', 'Printer (Multifunction)', 550, 1, 'electronic', 0, 1, NULL, NULL),
('v_res_r_perfume', 'Perfume Bottle (Green)', 300, 1, 'decorations', 1, 1, NULL, NULL),
('v_res_tre_bed1', 'Double Bed (White Frame)', 2500, 3, 'bed', 0, 1, NULL, NULL),
('v_res_tre_bed1_messy', 'Double Bed (Messy Blanket)', 2200, 3, 'bed', 0, 1, NULL, NULL),
('v_res_tre_bedsidetable', 'Nightstand (Single Drawer)', 5500, 1, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
('v_res_tre_chair', 'Chair (White Wooden)', 400, 1, 'chair', 1, 1, NULL, NULL),
('v_res_tre_fridge', 'Fridge (Retro)', 7800, 2, 'kitchen', 0, 1, 'storage', '{"weight":8000,"slots":8}'),
('v_res_tre_lightfan', 'Ceiling Fan (Wooden)', 800, 2, 'light', 1, 1, NULL, NULL),
('v_res_tt_bed', 'Bed (Simple, Plaid)', 1200, 3, 'bed', 0, 1, NULL, NULL),
('v_res_tt_bowlpile02', 'Stack of Plates', 40, 1, 'kitchen', 1, 1, NULL, NULL),
('v_res_vacuum', 'Vacuum Cleaner (Upright)', 1250, 1, 'electronic', 0, 1, NULL, NULL),
('v_ret_gc_chair03', 'Office Chair (Black Leather)', 800, 2, 'chair', 1, 1, NULL, NULL),
('v_ret_gc_shred', 'Shredder (Office)', 480, 1, 'electronic', 0, 1, NULL, NULL),
('v_ret_mirror', 'Wall Mirror (Gold Frame)', 300, 1, 'decorations', 0, 1, NULL, NULL),
('v_ret_ps_flowers_01', 'Flowers in Vase (Yellow)', 550, 2, 'plant', 1, 1, NULL, NULL),
('v_ret_ps_flowers_02', 'Flowers in Vase (Pink)', 500, 2, 'plant', 1, 1, NULL, NULL),
('v_ret_ta_paproll', 'Toilet Paper Roll (Dark Texture)', 15, 1, 'decorations', 1, 1, NULL, NULL),
('xm_lab_chairarm_03', 'Office Chair (Wood Frame)', 550, 2, 'chair', 1, 1, NULL, NULL),
('xm_prop_lab_desk_02', 'Modern Desk (Black&Wooden)', 3600, 3, 'table', 1, 1, NULL, NULL),
('zprop_bin_01a_old', 'Classic Bin (Mesh)', 280, 2, 'outdoor', 1, 0, NULL, NULL);

-- Structure for `inventory_items`
DROP TABLE IF EXISTS `inventory_items`;
CREATE TABLE `inventory_items` (
  `uniqueId` int(11) NOT NULL AUTO_INCREMENT,
  `inventoryId` varchar(100) DEFAULT NULL,
  `data` longtext NOT NULL,
  `lastModified` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`uniqueId`),
  KEY `idx_inventoryId` (`inventoryId`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `items`
DROP TABLE IF EXISTS `items`;
CREATE TABLE `items` (
  `name` varchar(100) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `data` longtext NOT NULL,
  PRIMARY KEY (`name`),
  KEY `idx_category` (`category`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `jeff_presets`
DROP TABLE IF EXISTS `jeff_presets`;
CREATE TABLE `jeff_presets` (
  `citizenid` varchar(50) NOT NULL,
  `vehicle_name` varchar(100) NOT NULL,
  `preset_name` varchar(100) NOT NULL,
  `props` longtext NOT NULL,
  PRIMARY KEY (`citizenid`,`vehicle_name`,`preset_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `jeffresources`
DROP TABLE IF EXISTS `jeffresources`;
CREATE TABLE `jeffresources` (
  `conheceu` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `koja_crafting`
DROP TABLE IF EXISTS `koja_crafting`;
CREATE TABLE `koja_crafting` (
  `#` int(11) NOT NULL AUTO_INCREMENT,
  `playerid` varchar(50) DEFAULT NULL,
  `currentXP` int(11) DEFAULT NULL,
  PRIMARY KEY (`#`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- Data for `koja_crafting`
INSERT INTO `koja_crafting` (`#`, `playerid`, `currentXP`) VALUES
(5, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 0);

-- Structure for `kq_emergency_presets`
DROP TABLE IF EXISTS `kq_emergency_presets`;
CREATE TABLE `kq_emergency_presets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '0',
  `description` text NOT NULL,
  `model` varchar(50) NOT NULL DEFAULT '0',
  `user` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`user`)),
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  `public` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Data for `kq_emergency_presets`
INSERT INTO `kq_emergency_presets` (`id`, `name`, `description`, `model`, `user`, `data`, `public`, `created_at`, `updated_at`) VALUES
(1, 'BUGATTI', '', '-101696514', '{"name":"ChillyCrab8454","id":"license:96d348f246a7b8d3624f6d7190ec5355d126076d"}', '{"sirenModes":[],"objects":[{"rotation":{"x":0.0,"y":0.0,"z":0.0},"speed":1,"model":"kq_police_siren_1_redblue","light_modes":[1,2,3],"delay":-1,"position":{"x":0.0,"y":0.0,"z":0.853}},{"rotation":{"x":0.0,"y":0.0,"z":0.0},"speed":1,"model":"kq_police_led_7_blue","light_modes":[1,2,3],"delay":-1,"position":{"x":0.658,"y":2.052,"z":-0.015}},{"rotation":{"x":0.0,"y":0.0,"z":0.0},"speed":1,"model":"kq_police_led_7_red","light_modes":[1,2,3],"delay":-1,"position":{"x":-0.641,"y":2.081,"z":0.001}},{"rotation":{"x":-2.21422243118286,"y":43.46599960327148,"z":3.22611403465271},"speed":1,"model":"kq_police_decal_c_6","position":{"x":-0.888,"y":0.135,"z":0.543},"delay":-1}],"lightsMode":0}', 0, 1782667214000.0, 1782667214000.0);

-- Structure for `kq_emergency_vehicles`
DROP TABLE IF EXISTS `kq_emergency_vehicles`;
CREATE TABLE `kq_emergency_vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `vehicle` varchar(50) NOT NULL DEFAULT '0',
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `vehicle` (`vehicle`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;

-- Data for `kq_emergency_vehicles`
INSERT INTO `kq_emergency_vehicles` (`id`, `vehicle`, `data`, `created_at`, `updated_at`) VALUES
(1, '67AWE637--101696514', '{"applied_preset":1}', 1782667259000.0, 1782667259000.0);

-- Structure for `kq_shellbuilder`
DROP TABLE IF EXISTS `kq_shellbuilder`;
CREATE TABLE `kq_shellbuilder` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `user` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`user`)),
  `coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`coords`)),
  `settings` longtext DEFAULT NULL,
  `builder_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`builder_data`)),
  `spawn_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`spawn_data`)),
  `thumbnail` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- Data for `kq_shellbuilder`
INSERT INTO `kq_shellbuilder` (`id`, `title`, `user`, `coords`, `settings`, `builder_data`, `spawn_data`, `thumbnail`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Big Workshop (Example)', '{"name":"Kuz","id":"license:e7875d5761664d494a6b11f74d54d76dc105c9d7"}', '{"x":-5000.0,"y":-4000.0,"z":800.0}', '{"timecycle":"DLC_Casino_Garage","teleporter":{"vehicles":1,"active":true,"z":29.79999923706054,"y":-2399.0,"x":1028.4000244140626,"w":270.79998779296877}}', '{"level":1,"tiles":{"0":{"-1":{"6":{"@tl":{"@c":1,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"5":{"@tl":{"@c":1,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"4":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"3":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_r":{"spill_4":{"@c":0}},"@w_l":{"wall_panel_1":{"@c":3},"socket":{"@c":21},"fusebox":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}}},"2":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"1":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_r":{"spill_2":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"}},"0":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-5":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"wspill_1":{"@c":0},"dedge_1":{"@c":0},"dimmer":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tx":"2","@br":true}}},"-6":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"dedge_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tx":"2","@br":true},"@w_b":{"@c":0,"@tx":"2","@br":true}}},"-4":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-1":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-3":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-2":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"7":{"@tl":{"@c":1,"@tx":"11"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"0"}}},"-2":{"6":{"@tl":{"@c":22,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"5":{"@tl":{"@c":22,"@tx":"11"},"@dc":{"@w_b":{"wspill_7":{"@c":7},"dedge_1":{"@c":0},"dedge_2":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_t":{"dedge_1":{"@c":0}},"@w_b":{"wall_panel_1":{"@c":3},"spill_3":{"@c":5}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"},"@w_b":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}}},"3":{"@tl":{"@c":1,"@tx":"13"},"@ws":{"@w_b":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_l":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_t":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_r":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}},"@cl":{"@c":0,"@tx":"0"}},"2":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_t":{"wall_panel_1":{"@c":3},"wspill_1":{"@c":0},"graff_5":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}}},"1":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"0":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-4":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_t":{"spill_6":{"@c":0}},"@w_b":{"bugzap":{"@c":21},"dedge_1":{"@c":0},"socket":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_b":{"@c":0,"@tx":"7","@br":true}}},"-1":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-3":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-2":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"7":{"@tl":{"@c":22,"@tx":"11"},"@dc":{"@w_t":{"graff_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}}}},"4":{"6":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"0"}},"5":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}},"@cl":{"@c":0,"@tx":"0"}},"4":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"},"@w_r":{"@c":0,"@tx":"7","@br":true}}},"3":{"@tl":{"@c":6,"@tx":"17"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10},"shelf_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}}},"2":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10}},"@w_b":{"wspill_4":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"1":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"towel_rail":{"@c":1}},"@w_r":{"wall_panel_1":{"@c":10}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"},"@w_r":{"@c":0,"@tx":"7","@br":true}}},"0":{"@tl":{"@c":6,"@tx":"17"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10},"w_drawers":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}}},"-4":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10}},"@w_b":{"wall_panel_1":{"@c":10},"fusebox":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":0,"@tx":"7","@br":true}}},"-1":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"-3":{"@tl":{"@c":6,"@tx":"17"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10},"shelf_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}}},"-2":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"control_panel":{"@c":0}},"@w_r":{"wall_panel_1":{"@c":10},"socket":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"},"@w_r":{"@c":0,"@tx":"7","@br":true}}},"7":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true},"@w_r":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"0"}}},"3":{"6":{"@tl":{"@c":22,"@tx":"11"},"@dc":{"@w_l":{"car_rack":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"}},"5":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}},"@cl":{"@c":0,"@tx":"0"}},"4":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"w_drawers":{"@c":0}},"@w_r":{"spill_4":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"3":{"@tl":{"@c":6,"@tx":"17"},"@cl":{"@c":0,"@tx":"0"}},"2":{"@tl":{"@c":1,"@tx":"17"},"@ws":{"@w_b":{"@c":2,"@tp":"wall_hole","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"0"}},"1":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"socket":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"wall_hole","@br":false,"@tx":"7"}}},"0":{"@tl":{"@c":6,"@tx":"17"},"@dc":{"@w_t":{"spill_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"}},"-4":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_b":{"wall_panel_1":{"@c":10},"shelf_2":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_b":{"@c":0,"@tx":"7","@br":true}}},"-1":{"@tl":{"@c":1,"@tx":"17"},"@ws":{"@w_b":{"@c":2,"@tp":"wall_hole","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"0"}},"-3":{"@tl":{"@c":6,"@tx":"17"},"@dc":{"@w_l":{"spill_9":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"}},"-2":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"socket":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"wall_hole","@br":false,"@tx":"7"}}},"7":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"0"}}},"2":{"6":{"@tl":{"@c":22,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"5":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}},"@cl":{"@c":0,"@tx":"0"}},"4":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"towel_rail":{"@c":1},"dedge_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"3":{"@tl":{"@c":6,"@tx":"17"},"@cl":{"@c":0,"@tx":"0"}},"2":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_b":{"fusebox":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"1":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"wart_9":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"0":{"@tl":{"@c":6,"@tx":"17"},"@cl":{"@c":0,"@tx":"0"}},"-4":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_b":{"wall_panel_1":{"@c":10},"elecbox":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_b":{"@c":0,"@tx":"7","@br":true}}},"-1":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_r":{"spill_2":{"@c":0}},"@w_b":{"w_drawers2":{"@c":0},"fusebox":{"@c":21}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"-3":{"@tl":{"@c":6,"@tx":"17"},"@dc":{"@w_l":{"spill_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"}},"-2":{"@tl":{"@c":1,"@tx":"17"},"@dc":{"@w_t":{"parking_sign":{"@c":21},"w_drawers2":{"@c":0},"wdecal_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"7":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"0"}}},"1":{"6":{"@tl":{"@c":1,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"5":{"@tl":{"@c":1,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"4":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"3":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"2":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"1":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"0":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-5":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"2","@br":true}}},"-6":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_r":{"wall_panel_1":{"@c":10}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":0,"@tx":"2","@br":true},"@w_b":{"@c":0,"@tx":"2","@br":true}}},"-4":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-1":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-3":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-2":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_b":{"spill_5":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"}},"7":{"@tl":{"@c":1,"@tx":"11"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"0"}}},"0":{"6":{"@tl":{"@c":1,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"5":{"@tl":{"@c":1,"@tx":"11"},"@cl":{"@c":0,"@tx":"0"}},"4":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"3":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"2":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"1":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"0":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-5":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-6":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_b":{"garage_door_6":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_b":{"@c":0,"@tx":"2","@br":true}}},"-4":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-1":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-3":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"-2":{"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"}},"7":{"@tl":{"@c":1,"@tx":"11"},"@dc":{"@w_t":{"workbench_2":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}}}},"-5":{"6":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_b":{"shelf_1":{"@c":7}},"@w_t":{"shelf_2":{"@c":7}},"@w_r":{"litter_5":{"@c":7}}},"@cl":{"@c":1,"@tx":"f3"}},"5":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_r":{"spill_1":{"@c":7},"lamp_4":{"@c":20}},"@w_l":{"litter_4":{"@c":0}}},"@cl":{"@c":1,"@tx":"f3"}},"4":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_b":{"rack_2":{"@c":7}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_b":{"@c":2,"@tx":"2","@br":true}}},"2":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_t":{"neon_blarneys":{"@c":29}},"@w_l":{"wart_9":{"@c":21},"dedge_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_t":{"@c":0,"@tx":"1","@br":true},"@w_l":{"@c":0,"@tx":"1","@br":true}}},"1":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_r":{"spill_1":{"@c":5}},"@w_l":{"radiator":{"@c":21},"dedge_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_l":{"@br":true,"@tp":"@wwd","@c":0,"@ex":{"@wd":{"@c":0,"@tx":"3"}},"@tx":"1"}}},"0":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_l":{"kitch_sink_1":{"@c":6},"dimmer":{"@c":21}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_l":{"@c":0,"@tx":"1","@br":true}}},"-4":{"@tl":{"@c":0,"@tx":"6"},"@dc":{"@w_l":{"towel_rail":{"@c":0}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_l":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":0,"@tx":"7","@br":true}}},"-1":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_l":{"kitch_fridge_1":{"@c":6}},"@w_b":{"dedge_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_l":{"@c":0,"@tx":"1","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"11"}}},"-3":{"@tl":{"@c":0,"@tx":"6"},"@dc":{"@w_r":{"lamp_1":{"@c":52}},"@w_l":{"sink_3":{"@c":1}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_t":{"@c":0,"@tp":"@hw","@br":false,"@tx":"5"},"@w_l":{"@c":0,"@tx":"7","@br":true}}},"-2":{"@tl":{"@c":0,"@tx":"6"},"@dc":{"@w_l":{"toilet_1":{"@c":1}},"@w_b":{"tp_roll":{"@c":0}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_b":{"@c":0,"@tp":"@hw","@br":false,"@tx":"5"},"@w_t":{"@c":11,"@tp":"@w","@br":false,"@tx":"9"},"@w_l":{"@c":0,"@tx":"7","@br":true}}},"7":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_l":{"spill_4":{"@c":7}},"@w_t":{"shelf_1":{"@c":7}},"@w_r":{"lamp_4":{"@c":20}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_t":{"@c":2,"@tx":"2","@br":true}}}},"-6":{"6":{"@tl":{"@c":1,"@tx":"9"},"@ws":{"@w_l":{"@c":2,"@tx":"2","@br":true}},"@cl":{"@c":1,"@tx":"f3"}},"5":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_l":{"wspill_5":{"@c":7}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_l":{"@c":2,"@tx":"2","@br":true}}},"4":{"@tl":{"@c":1,"@tx":"9"},"@ws":{"@w_l":{"@c":2,"@tx":"2","@br":true},"@w_b":{"@c":2,"@tx":"2","@br":true}},"@cl":{"@c":1,"@tx":"f3"}},"7":{"@tl":{"@c":1,"@tx":"9"},"@ws":{"@w_t":{"@c":2,"@tx":"2","@br":true},"@w_l":{"@c":2,"@tx":"2","@br":true}},"@cl":{"@c":1,"@tx":"f3"}}},"-4":{"6":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_r":{"wdecal_5":{"@c":7}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_r":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"5":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_r":{"wspill_3":{"@c":7},"graff_2":{"@c":0}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_r":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":1,"@tx":"9"},"@dc":{"@w_b":{"wspill_7":{"@c":7}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_r":{"@br":false,"@tp":"@dw","@c":2,"@ex":{"@d":{"@c":0,"@tx":"19"}},"@tx":"2"},"@w_b":{"@c":2,"@tx":"2","@br":true}}},"2":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_r":{"dartboard":{"@c":0}},"@w_b":{"spill_3":{"@c":5}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_t":{"@c":0,"@tx":"1","@br":true},"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}}},"1":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_r":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@d":{"@c":0,"@tx":"9"}},"@tx":"1"}},"@cl":{"@c":0,"@tx":"5"}},"0":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_r":{"kitch_1":{"@c":6}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}}},"-4":{"@tl":{"@c":0,"@tx":"6"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"},"@w_b":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"5"}},"-1":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_l":{"lamp_1":{"@c":2}},"@w_b":{"dedge_1":{"@c":0}},"@w_r":{"kitch_cook_1":{"@c":6}}},"@cl":{"@c":0,"@tx":"5"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"11"}}},"-3":{"@tl":{"@c":0,"@tx":"6"},"@ws":{"@w_r":{"@c":0,"@tp":"@dw","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"5"}},"-2":{"@tl":{"@c":0,"@tx":"6"},"@ws":{"@w_t":{"@c":11,"@tp":"@w","@br":false,"@tx":"9"},"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"5"}},"7":{"@tl":{"@c":1,"@tx":"9"},"@ws":{"@w_t":{"@c":2,"@tx":"2","@br":true},"@w_r":{"@br":false,"@tp":"@dw","@c":2,"@ex":{"@d":{"@c":0,"@tx":"19"}},"@tx":"2"}},"@cl":{"@c":1,"@tx":"f3"}}},"-3":{"6":{"@tl":{"@c":22,"@tx":"11"},"@dc":{"@w_l":{"banner_3":{"@c":0},"dedge_2":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"5":{"@tl":{"@c":22,"@tx":"11"},"@dc":{"@w_l":{"dedge_2":{"@c":0}},"@w_b":{"w_drawers2":{"@c":0}},"@w_r":{"dedge_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"wall_trim_d":{"@c":6}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"},"@w_l":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@df":{"@c":6,"@tx":"0"}},"@tx":"7"}}},"3":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_r":{"wall_panel_1":{"@c":3}},"@w_l":{"wall_trim":{"@c":6}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_r":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_l":{"@c":0,"@tx":"7","@br":true}}},"2":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"wall_trim":{"@c":6}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"1":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"wall_trim_d":{"@c":6}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@df":{"@c":6,"@tx":"0"}},"@tx":"7"}}},"0":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_r":{"spill_8":{"@c":0}},"@w_l":{"wall_trim":{"@c":6}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"-4":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"wspill_3":{"@c":0},"dedge_1":{"@c":0},"parking_sign":{"@c":0},"wall_trim":{"@c":6}},"@w_b":{"t_rack":{"@c":0},"dedge_1":{"@c":0}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"},"@w_b":{"@c":0,"@tx":"7","@br":true}}},"-1":{"@dc":{"@w_l":{"wall_trim":{"@c":6}}},"@st":{"@c":2,"@tx":"0","side":"@w_b"},"@tl":{"@c":1,"@tx":"13"},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"-3":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"wall_trim_d":{"@c":6}}},"@cl":{"@c":1,"@tx":"f3"},"@ws":{"@w_l":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@df":{"@c":6,"@tx":"0"},"@d":{"@c":0,"@tx":"12"}},"@tx":"7"}}},"-2":{"@tl":{"@c":1,"@tx":"13"},"@dc":{"@w_l":{"wall_trim":{"@c":6}}},"@cl":{"@c":0,"@tx":"0"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"7":{"@tl":{"@c":22,"@tx":"11"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true},"@w_l":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@df":{"@c":3,"@tx":"0"}},"@tx":"7"}},"@cl":{"@c":0,"@tx":"0"}}}},"1":{"-1":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f3"}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_l":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}},"@cl":{"@c":0,"@tx":"f1"}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-5":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_l":{"@c":0,"@tx":"2","@br":true}},"@cl":{"@c":0,"@tx":"f1"}},"-6":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_l":{"@c":0,"@tx":"2","@br":true},"@w_b":{"@c":0,"@tx":"2","@br":true}},"@cl":{"@c":0,"@tx":"f1"}},"-4":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-3":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f3"}}},"-2":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"lamp_1":{"@c":2}}},"@cl":{"@c":11,"@tx":"6"}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"dedge_3":{"@c":0}}},"@cl":{"@c":11,"@tx":"3"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"},"@w_b":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_b":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_l":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_t":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_r":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}},"@cl":{"@c":0,"@tx":"f1"}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"}},"@cl":{"@c":0,"@tx":"f1"}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-4":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_l":{"@c":0,"@tp":"quart_wall","@br":false,"@tx":"7"},"@w_b":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f1"}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-3":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_l":{"@c":0,"@tp":"quart_wall","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"f1"}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"banner_4":{"@c":0}}},"@cl":{"@c":11,"@tx":"3"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}}}},"4":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f3"}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"dedge_3":{"@c":0}},"@w_r":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"},"@w_r":{"@c":0,"@tx":"7","@br":true}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_r":{"wvent_H":{"@c":21},"dedge_3":{"@c":0}},"@w_l":{"lamp_5":{"@c":16}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_r":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"},"@w_r":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f1"}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_r":{"wspill_9":{"@c":0},"wspill_8":{"@c":0},"wvent_H":{"@c":21}},"@w_l":{"lamp_5":{"@c":16}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}}},"-4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_r":{"wspill_8":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":0,"@tx":"7","@br":true}}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"f1"}},"-3":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_r":{"wvent_H":{"@c":21}},"@w_l":{"lamp_5":{"@c":16}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tx":"7","@br":true}}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_r":{"graff_4":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"},"@w_r":{"@c":0,"@tx":"7","@br":true}}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true},"@w_r":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f3"}}},"3":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":11,"@tx":"6"}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"dedge_3":{"@c":0}}},"@cl":{"@c":11,"@tx":"3"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"wspill_9":{"@c":0},"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"banner_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"f1"}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-4":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_b":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f1"}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"f1"}},"-3":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"banner_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":11,"@tx":"3"}}},"2":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f3"}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"wvent_H":{"@c":21},"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"lamp_5":{"@c":16}}},"@cl":{"@c":0,"@tx":"f1"}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"wspill_4":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"f1"}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"lamp_5":{"@c":16}}},"@cl":{"@c":0,"@tx":"f1"}},"-4":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_b":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f1"}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"wspill_8":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}}},"-3":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"lamp_5":{"@c":16}}},"@cl":{"@c":0,"@tx":"f1"}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"7"}},"@cl":{"@c":0,"@tx":"f1"}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f3"}}},"1":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f3"}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"dedge_3":{"@c":0},"wspill_5":{"@c":7}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"cctv":{"@c":21},"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_r":{"wvent":{"@c":21}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tx":"2","@br":true}}},"-6":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"cctv":{"@c":21}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tx":"2","@br":true},"@w_b":{"@c":0,"@tx":"2","@br":true}}},"-4":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-3":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"wspill_3":{"@c":7}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}}}},"0":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"lamp_2":{"@c":20}}},"@cl":{"@c":0,"@tx":"f3"}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"banner_2":{"@c":0},"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"lamp_1":{"@c":1}}},"@cl":{"@c":0,"@tx":"f1"}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"lamp_2":{"@c":20}}},"@cl":{"@c":0,"@tx":"f1"}},"-5":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-6":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_b":{"@c":0,"@tx":"2","@br":true}},"@cl":{"@c":0,"@tx":"f1"}},"-4":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"-3":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_b":{"lamp_1":{"@c":1}}},"@cl":{"@c":0,"@tx":"f1"}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@cl":{"@c":0,"@tx":"f1"}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true}},"@cl":{"@c":0,"@tx":"f3"}}},"-5":{"-1":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_r":{"wspill_8":{"@c":5}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_t":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}}},"-2":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_r":{"@c":0,"@tp":"@dw","@br":false,"@tx":"1"}},"@cl":{"@c":1,"@tx":"5"}},"1":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_l":{"radiator":{"@c":21}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_l":{"@br":true,"@tp":"@wwd","@c":0,"@ex":{"@wd":{"@c":0,"@tx":"3"}},"@tx":"1"}}},"2":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_t":{"shelf_4":{"@c":21}},"@w_l":{"wart_1":{"@c":21}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_t":{"@c":0,"@tx":"1","@br":true},"@w_l":{"@c":0,"@tx":"1","@br":true}}},"-3":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_r":{"coat_hook_2":{"@c":0}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}}},"0":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_l":{"pic_4":{"@c":21}},"@w_b":{"socket":{"@c":21}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_l":{"@c":0,"@tx":"1","@br":true},"@w_b":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}}},"-4":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_b":{"@c":0,"@tx":"1","@br":true}},"@cl":{"@c":1,"@tx":"5"}}},"-6":{"-4":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_t":{"desk_4":{"@c":0}},"@w_b":{"socket":{"@c":21}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_b":{"@c":0,"@tx":"1","@br":true}}},"-3":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_t":{"lamp_1":{"@c":1}}},"@cl":{"@c":1,"@tx":"5"}},"-1":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_t":{"neon_rag":{"@c":21}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_t":{"@c":0,"@tx":"1","@br":true}}},"-2":{"@tl":{"@c":2,"@tx":"14"},"@cl":{"@c":1,"@tx":"5"}}},"-7":{"-4":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_b":{"wspill_6":{"@c":5}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_l":{"@c":0,"@tx":"1","@br":true},"@w_b":{"@c":0,"@tx":"1","@br":true}}},"-3":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_l":{"@c":0,"@tx":"1","@br":true}},"@cl":{"@c":1,"@tx":"5"}},"-1":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_t":{"@c":0,"@tx":"1","@br":true},"@w_l":{"@c":0,"@tx":"1","@br":true}},"@cl":{"@c":1,"@tx":"5"}},"-2":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_l":{"radiator":{"@c":21}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_l":{"@br":true,"@tp":"@wwd","@c":0,"@ex":{"@wd":{"@c":0,"@tx":"3"}},"@tx":"1"}}}},"-4":{"-1":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_t":{"@c":0,"@ex":{"@df":{"@c":2,"@tx":"0"},"@d":{"@c":0,"@tx":"9"}},"@br":false,"@tp":"@dw"},"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}},"@cl":{"@c":1,"@tx":"5"}},"-2":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_l":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@df":{"@c":2,"@tx":"0"},"@d":{"@c":0,"@tx":"9"}},"@tx":"1"}},"@cl":{"@c":1,"@tx":"5"}},"1":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_t":{"spill_3":{"@c":5}},"@w_b":{"lamp_1":{"@c":1}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_r":{"@c":0,"@tp":"wall_hole","@br":false,"@tx":"1"}}},"2":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_t":{"@c":0,"@tx":"1","@br":true},"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}},"@cl":{"@c":1,"@tx":"5"}},"-3":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_l":{"pic_3":{"@c":21}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"}}},"0":{"@tl":{"@c":2,"@tx":"14"},"@ws":{"@w_r":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_b":{"@c":0,"@tp":"@dw","@br":false,"@tx":"1"}},"@cl":{"@c":1,"@tx":"5"}},"-4":{"@tl":{"@c":2,"@tx":"14"},"@dc":{"@w_b":{"wspill_9":{"@c":5}}},"@cl":{"@c":1,"@tx":"5"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"1"},"@w_b":{"@c":0,"@tx":"1","@br":true},"@w_r":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@d":{"@c":0,"@tx":"8"}},"@tx":"1"}}}},"-3":{"6":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_l":{"@c":0,"@tx":"7","@br":true}}},"5":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"dedge_3":{"@c":0}},"@w_b":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_l":{"@c":0,"@tx":"7","@br":true},"@w_b":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"}}},"4":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_t":{"dedge_3":{"@c":0}},"@w_l":{"wall_trimt":{"@c":6}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_t":{"@c":2,"@tp":"@w","@br":false,"@tx":"2"},"@w_l":{"@c":0,"@tx":"7","@br":true}}},"3":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"wall_trimt":{"@c":6},"lamp_1":{"@c":1}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":10,"@tp":"@w","@br":false,"@tx":"0"},"@w_l":{"@c":0,"@tx":"7","@br":true}}},"2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"wall_trimt":{"@c":6},"wspill_4":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"1":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"wall_trimt":{"@c":6}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_l":{"@c":0,"@tp":"wall_hole","@br":false,"@tx":"7"}}},"0":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"wall_trimt":{"@c":6}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"-4":{"@tl":{"@c":0,"@tx":"8"},"@dc":{"@w_l":{"wall_trimt":{"@c":6}},"@w_b":{"wspill_7":{"@c":0},"control_panel":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_l":{"@br":false,"@tp":"@dw","@c":0,"@ex":{"@df":{"@c":6,"@tx":"0"}},"@tx":"7"},"@w_b":{"@c":0,"@tx":"7","@br":true},"@w_r":{"@c":0,"@tp":"quart_wall","@br":false,"@tx":"7"}}},"-1":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"wall_trimt":{"@c":6},"banner_1":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"-3":{"@tl":{"@c":0,"@tx":"8"},"@dc":{"@w_l":{"wall_trimt":{"@c":6},"socket":{"@c":21},"wspill_6":{"@c":0}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_r":{"@c":0,"@tp":"quart_wall","@br":false,"@tx":"7"},"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"-2":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"wall_trimt":{"@c":6}}},"@cl":{"@c":0,"@tx":"f1"},"@ws":{"@w_l":{"@c":0,"@tp":"@w","@br":false,"@tx":"7"}}},"7":{"@tl":{"@c":0,"@tx":"@nn"},"@dc":{"@w_l":{"dedge_3":{"@c":0}}},"@cl":{"@c":0,"@tx":"f3"},"@ws":{"@w_t":{"@c":0,"@tx":"7","@br":true},"@w_l":{"@c":0,"@tx":"7","@br":true}}}}}},"spawnPoint":{"x":0.0,"y":-5.0,"z":0.0,"w":0.0}}', '{"entities":[[1104221633,1,"-12,8,0","0,0,90",1],[1104221633,1,"-12,10,0","0,0,90",1],[1104221633,1,"-12,12,0","0,0,90",1],[1104221633,1,"-12,14,0","0,0,90",1],[-239983005,0,"-10,-8,0","0,0,90",1],[-239983005,0,"-10,-6,0","0,0,90",1],[-239983005,0,"-10,-4,0","0,0,90",1],[2030240800,2,"-10,-2,0.01","0,0,90",1],[2030240800,2,"-10,0,0.01","0,0,90",1],[2030240800,2,"-10,2,0.01","0,0,90",1],[2030240800,2,"-10,4,0.01","0,0,90",1],[1104221633,1,"-10,8,0","0,0,90",1],[1104221633,1,"-10,10,0","0,0,90",1],[1104221633,1,"-10,12,0","0,0,90",1],[1104221633,1,"-10,14,0","0,0,90",1],[-239983005,0,"-8,-8,0","0,0,90",1],[-239983005,0,"-8,-6,0","0,0,90",1],[-239983005,0,"-8,-4,0","0,0,90",1],[2030240800,2,"-8,-2,0.01","0,0,90",1],[2030240800,2,"-8,0,0.01","0,0,90",1],[2030240800,2,"-8,2,0.01","0,0,90",1],[2030240800,2,"-8,4,0.01","0,0,90",1],[1104221633,1,"-8,8,0","0,0,90",1],[1104221633,1,"-8,10,0","0,0,90",1],[1104221633,1,"-8,12,0","0,0,90",1],[1104221633,1,"-8,14,0","0,0,90",1],[-1423939494,1,"-6,-8,0","0,0,90",1],[-1423939494,1,"-6,-6,0","0,0,90",1],[-1423939494,1,"-6,-4,0","0,0,90",1],[-1423939494,1,"-6,-2,0","0,0,90",1],[-1423939494,1,"-6,0,0","0,0,90",1],[-1423939494,1,"-6,2,0","0,0,90",1],[-1423939494,1,"-6,4,0","0,0,90",1],[-1423939494,1,"-6,6,0","0,0,90",1],[-1423939494,1,"-6,8,0","0,0,90",1],[1698684062,22,"-6,10,0","0,0,90",1],[1698684062,22,"-6,12,0","0,0,90",1],[1698684062,22,"-6,14,0","0,0,90",1],[-1423939494,1,"-4,-8,0","0,0,90",1],[-1423939494,1,"-4,-6,0","0,0,90",1],[-1423939494,1,"-4,-4,0","0,0,90",1],[-1423939494,1,"-4,-2,0","0,0,90",1],[-1423939494,1,"-4,0,0","0,0,90",1],[-1423939494,1,"-4,2,0","0,0,90",1],[-1423939494,1,"-4,4,0","0,0,90",1],[-1423939494,1,"-4,6,0","0,0,90",1],[-1423939494,1,"-4,8,0","0,0,90",1],[1698684062,22,"-4,10,0","0,0,90",1],[1698684062,22,"-4,12,0","0,0,90",1],[1698684062,22,"-4,14,0","0,0,90",1],[-1423939494,1,"-2,-12,0","0,0,90",1],[-1423939494,1,"-2,-10,0","0,0,90",1],[-1423939494,1,"-2,-8,0","0,0,90",1],[-1423939494,1,"-2,-6,0","0,0,90",1],[-1423939494,1,"-2,-4,0","0,0,90",1],[-1423939494,1,"-2,-2,0","0,0,90",1],[-1423939494,1,"-2,0,0","0,0,90",1],[-1423939494,1,"-2,2,0","0,0,90",1],[-1423939494,1,"-2,4,0","0,0,90",1],[-1423939494,1,"-2,6,0","0,0,90",1],[-1423939494,1,"-2,8,0","0,0,90",1],[1698684062,1,"-2,10,0","0,0,90",1],[1698684062,1,"-2,12,0","0,0,90",1],[1698684062,1,"-2,14,0","0,0,90",1],[-1423939494,1,"0,-12,0","0,0,90",1],[-1423939494,1,"0,-10,0","0,0,90",1],[-1423939494,1,"0,-8,0","0,0,90",1],[-1423939494,1,"0,-6,0","0,0,90",1],[-1423939494,1,"0,-4,0","0,0,90",1],[-1423939494,1,"0,-2,0","0,0,90",1],[-1423939494,1,0,"0,0,90",1],[-1423939494,1,"0,2,0","0,0,90",1],[-1423939494,1,"0,4,0","0,0,90",1],[-1423939494,1,"0,6,0","0,0,90",1],[-1423939494,1,"0,8,0","0,0,90",1],[1698684062,1,"0,10,0","0,0,90",1],[1698684062,1,"0,12,0","0,0,90",1],[1698684062,1,"0,14,0","0,0,90",1],[-1423939494,1,"2,-12,0","0,0,90",1],[-1423939494,1,"2,-10,0","0,0,90",1],[-1423939494,1,"2,-8,0","0,0,90",1],[-1423939494,1,"2,-6,0","0,0,90",1],[-1423939494,1,"2,-4,0","0,0,90",1],[-1423939494,1,"2,-2,0","0,0,90",1],[-1423939494,1,"2,0,0","0,0,90",1],[-1423939494,1,"2,2,0","0,0,90",1],[-1423939494,1,"2,4,0","0,0,90",1],[-1423939494,1,"2,6,0","0,0,90",1],[-1423939494,1,"2,8,0","0,0,90",1],[1698684062,1,"2,10,0","0,0,90",1],[1698684062,1,"2,12,0","0,0,90",1],[1698684062,1,"2,14,0","0,0,90",1],[-164757900,1,"4,-8,0.007","0,0,90",1],[-164757900,6,"4,-6,0.007","0,0,90",1],[-164757900,1,"4,-4,0.007","0,0,90",1],[-164757900,1,"4,-2,0.007","0,0,90",1],[-164757900,6,"4,0,0.007","0,0,90",1],[-164757900,1,"4,2,0.007","0,0,90",1],[-164757900,1,"4,4,0.007","0,0,90",1],[-164757900,6,"4,6,0.007","0,0,90",1],[-164757900,1,"4,8,0.007","0,0,90",1],[1698684062,22,"4,10,0","0,0,90",1],[1698684062,22,"4,12,0","0,0,90",1],[1698684062,22,"4,14,0","0,0,90",1],[-164757900,1,"6,-8,0.007","0,0,90",1],[-164757900,6,"6,-6,0.007","0,0,90",1],[-164757900,1,"6,-4,0.007","0,0,90",1],[-164757900,1,"6,-2,0.007","0,0,90",1],[-164757900,6,"6,0,0.007","0,0,90",1],[-164757900,1,"6,2,0.007","0,0,90",1],[-164757900,1,"6,4,0.007","0,0,90",1],[-164757900,6,"6,6,0.007","0,0,90",1],[-164757900,1,"6,8,0.007","0,0,90",1],[1698684062,22,"6,10,0","0,0,90",1],[1698684062,22,"6,12,0","0,0,90",1],[1698684062,22,"6,14,0","0,0,90",1],[-164757900,1,"8,-8,0.007","0,0,90",1],[-164757900,6,"8,-6,0.007","0,0,90",1],[-164757900,1,"8,-4,0.007","0,0,90",1],[-164757900,1,"8,-2,0.007","0,0,90",1],[-164757900,6,"8,0,0.007","0,0,90",1],[-164757900,1,"8,2,0.007","0,0,90",1],[-164757900,1,"8,4,0.007","0,0,90",1],[-164757900,6,"8,6,0.007","0,0,90",1],[-164757900,1,"8,8,0.007","0,0,90",1],[1698684062,22,"8,10,0","0,0,90",1],[1698684062,22,"8,12,0","0,0,90",1],[1698684062,22,"8,14,0","0,0,90",1],[2030240800,2,"-14,-8,3.06","0,0,90",1],[2030240800,2,"-14,-6,3.06","0,0,90",1],[2030240800,2,"-14,-4,3.06","0,0,90",1],[2030240800,2,"-14,-2,3.06","0,0,90",1],[2030240800,2,"-12,-8,3.06","0,0,90",1],[2030240800,2,"-12,-6,3.06","0,0,90",1],[2030240800,2,"-12,-4,3.06","0,0,90",1],[2030240800,2,"-12,-2,3.06","0,0,90",1],[2030240800,2,"-10,-8,3.06","0,0,90",1],[2030240800,2,"-10,-6,3.06","0,0,90",1],[2030240800,2,"-10,-4,3.06","0,0,90",1],[2030240800,2,"-10,-2,3.06","0,0,90",1],[2030240800,2,"-10,0,3.06","0,0,90",1],[2030240800,2,"-10,2,3.06","0,0,90",1],[2030240800,2,"-10,4,3.06","0,0,90",1],[2030240800,2,"-8,-8,3.06","0,0,90",1],[2030240800,2,"-8,-6,3.06","0,0,90",1],[2030240800,2,"-8,-4,3.06","0,0,90",1],[2030240800,2,"-8,-2,3.06","0,0,90",1],[2030240800,2,"-8,0,3.06","0,0,90",1],[2030240800,2,"-8,2,3.06","0,0,90",1],[2030240800,2,"-8,4,3.06","0,0,90",1],[566724225,0,"-6,-8,3.05","0,0,90",1],[566724225,0,"-6,-6,3.05","0,0,90",1],[1698684062,1,"-12,8,2.997","-180,0,0",1],[1104221633,1,"-12,8,0","0,0,90",1],[-1120035952,2,"-12,8,0","0,0,90",1],[-1120035952,2,"-12,8,0",0,1],[1698684062,1,"-12,10,2.997","-180,0,0",1],[1104221633,1,"-12,10,0","0,0,90",1],[-688857505,7,"-12.93,10,1.7","90,0,90",1],[-1120035952,2,"-12,10,0",0,1],[1698684062,1,"-12,12,2.997","-180,0,0",1],[1104221633,1,"-12,12,0","0,0,90",1],[-1120035952,2,"-12,12,0",0,1],[1698684062,1,"-12,14,2.997","-180,0,0",1],[1104221633,1,"-12,14,0","0,0,90",1],[-1120035952,2,"-12,14,0","0,0,-90",1],[-1120035952,2,"-12,14,0",0,1],[1182111617,0,"-10,-8,0",0,1],[-239983005,0,"-10,-8,0","0,0,90",1],[337341755,0,"-10.93,-8,0.9","0,0,90",1],[-1889091597,0,"-10,-8,0","0,0,90",1],[-1889091597,0,"-10,-8,0",0,1],[1182111617,0,"-10,-6,0",0,1],[-239983005,0,"-10,-6,0","0,0,90",1],[-1730283893,52,"-10,-6,0","0,0,-90",1],[-1674556377,1,"-10.63,-6,0","0,0,90",1],[2099529835,0,"-10,-6,0","0,0,-90",1],[-1889091597,0,"-10,-6,0",0,1],[1182111617,0,"-10,-4,0",0,1],[-239983005,0,"-10,-4,0","0,0,90",1],[149803107,0,"-10,-4.93,0.9","0,0,-180",1],[-930879665,1,"-10.62,-4,0","0,0,90",1],[1249287318,11,"-10,-4,0","0,0,-90",1],[2099529835,0,"-10,-4,0","0,0,90",1],[-1889091597,0,"-10,-4,0",0,1],[1182111617,0,"-10,-2,0",0,1],[2030240800,2,"-10,-2,0.01","0,0,90",1],[1424426485,0,"-10,-2,0","0,0,90",1],[-1475401166,6,"-10,-2,0",0,1],[1777458060,2,"-10,-2,0","0,0,90",1],[-1474858684,0,"-10,-2,0",0,1],[1182111617,0,"-10,0,0",0,1],[2030240800,2,"-10,0,0.01","0,0,90",1],[-92963831,21,"-10.93,0,1.4","0,0,90",1],[1480071296,6,"-10,0,0",0,1],[-1474858684,0,"-10,0,0",0,1],[1182111617,0,"-10,2,0",0,1],[2030240800,2,"-10,2,0.01","0,0,90",1],[-98687819,5,"-10.25,1.73,0.01","0,0,-95",1],[1424426485,0,"-10,2,0",0,1],[-124423142,0,"-10.001,2,0",0,1],[965480654,0,"-10,2,0",0,1],[1182111617,0,"-10,4,0",0,1],[2030240800,2,"-10,4,0.01","0,0,90",1],[514028339,29,"-10,4.91,2.1",0,1],[1424426485,0,"-10,4,0",0,1],[1275080553,21,"-10.92,4,1.7","0,0,90",1],[-1474858684,0,"-10,4,0","0,0,-90",1],[-1474858684,0,"-10,4,0",0,1],[1698684062,1,"-10,8,2.997","-180,0,0",1],[1104221633,1,"-10,8,0","0,0,90",1],[-880324544,7,"-10,8.2,0","0,0,90",1],[-1120035952,2,"-10,8,0","0,0,90",1],[1698684062,1,"-10,10,2.997","-180,0,0",1],[1104221633,1,"-10,10,0","0,0,90",1],[-98687819,7,"-10.32,9.75,0.01","0,0,-77",1],[-1618253671,20,"-10,10,2.98","0,0,-90",1],[-1671360865,0,"-9.68,10.25,0.01","0,0,103",1],[1698684062,1,"-10,12,2.997","-180,0,0",1],[1104221633,1,"-10,12,0","0,0,90",1],[1207821893,7,"-10.07,12.11,0.01","0,0,-65",1],[-406357375,7,"-10,12.54,0",0,1],[328474980,7,"-10,11.46,0","0,0,-180",1],[1698684062,1,"-10,14,2.997","-180,0,0",1],[1104221633,1,"-10,14,0","0,0,90",1],[-1618253671,20,"-10,14,2.98","0,0,-90",1],[328474980,7,"-10,14.54,0",0,1],[-452199787,7,"-9.83,14.05,0.01","0,0,65",1],[-1120035952,2,"-10,14,0","0,0,-90",1],[1182111617,0,"-8,-8,0",0,1],[-239983005,0,"-8,-8,0","0,0,90",1],[-1889091597,0,"-8,-8,0","0,0,-180",1],[-1889091597,0,"-8,-8,0","0,0,90",1],[1182111617,0,"-8,-6,0",0,1],[-239983005,0,"-8,-6,0","0,0,90",1],[-750104796,0,"-8,-6,0","0,0,-180",1],[1182111617,0,"-8,-4,0",0,1],[-239983005,0,"-8,-4,0","0,0,90",1],[-1889091597,0,"-8,-4,0","0,0,-180",1],[1249287318,11,"-8,-4,0","0,0,-90",1],[1182111617,0,"-8,-2,0",0,1],[2030240800,2,"-8,-2,0.01","0,0,90",1],[1852005748,6,"-8,-2,0","0,0,180",1],[1424426485,0,"-8,-2,0","0,0,90",1],[-1730283893,2,"-8,-2,0","0,0,90",1],[-1474858684,0,"-8,-2,0","0,0,-180",1],[1777458060,2,"-8,-2,0","0,0,90",1],[1182111617,0,"-8,0,0",0,1],[2030240800,2,"-8,0,0.01","0,0,90",1],[1770323810,6,"-8,0,0","0,0,180",1],[-1474858684,0,"-8,0,0","0,0,-180",1],[1182111617,0,"-8,2,0",0,1],[2030240800,2,"-8,2,0.01","0,0,90",1],[1647181300,0,"-7,2.65,1.16","0,0,-90",false],[1859061291,0,"-8,2,0","0,0,-180",1],[1182111617,0,"-8,4,0",0,1],[2030240800,2,"-8,4,0.01","0,0,90",1],[-1113392619,0,"-7.06,4,1.65","0,0,-90",1],[-709927976,5,"-8.21,4.38,0.01","0,0,160",1],[-1474858684,0,"-8,4,0","0,0,-180",1],[-1474858684,0,"-8,4,0","0,0,-90",1],[1698684062,1,"-8,8,2.997","-180,0,0",1],[1104221633,1,"-8,8,0","0,0,90",1],[-1285351612,7,"-8,7.07,1.2","90,0,-180",1],[1353462120,0,"-7,7.35,1.161","0,0,-90",false],[-494408289,2,"-8,8,0","0,0,-180",1],[-1120035952,2,"-8,8,0","0,0,90",1],[1698684062,1,"-8,10,2.997","-180,0,0",1],[1104221633,1,"-8,10,0","0,0,90",1],[-2132178807,0,"-8,10,0","0,0,180",1],[-709927976,7,"-7.07,10,1.1","90,0,-90",1],[-1120035952,2,"-8,10,0","0,0,-180",1],[1698684062,1,"-8,12,2.997","-180,0,0",1],[1104221633,1,"-8,12,0","0,0,90",1],[-11820225,7,"-7.08,12,1.6","0,0,-90",1],[-1120035952,2,"-8,12,0","0,0,-180",1],[1698684062,1,"-8,14,2.997","-180,0,0",1],[1104221633,1,"-8,14,0","0,0,90",1],[1353462120,0,"-7,13.35,1.161","0,0,-90",false],[-494408289,2,"-8,14,0","0,0,-180",1],[-1120035952,2,"-8,14,0","0,0,-90",1],[1698684062,1,"-6,-8,2.997","-180,0,0",1],[-1423939494,1,"-6,-8,0","0,0,90",1],[1424426485,0,"-6,-8,0","0,0,90",1],[-472365306,0,"-6,-8.44,1.1","0,0,-180",1],[1424426485,0,"-6,-8,0",0,1],[1147535080,0,"-6.92,-8,1","0,0,90",1],[1780128341,6,"-6,-8,0",0,1],[-709927976,0,"-6.93,-8,1.1","90,0,90",1],[-1889091597,0,"-6,-8,0","0,0,90",1],[-1889091597,0,"-6,-8,0",0,1],[1698684062,1,"-6,-6,2.997","-180,0,0",1],[-1423939494,1,"-6,-6,0","0,0,90",1],[1583887730,6,"-6,-6,0",0,1],[1209504117,0,"-7,-6.65,1.175","0,0,90",false],[-457560855,6,"-6,-6,-0.01",0,1],[-750104796,0,"-6,-6,0",0,1],[-1423939494,1,"-6,-4,0","0,0,90",1],[1780128341,6,"-6,-4,0",0,1],[-1889091597,0,"-6,-4,0",0,1],[-1423939494,1,"-6,-2,0","0,0,90",1],[910278359,2,"-6,-2,0","0,0,-180",1],[1780128341,6,"-6,-2,0",0,1],[-1889091597,0,"-6,-2,0",0,1],[-1423939494,1,"-6,0,0","0,0,90",1],[-1675368254,0,"-5.92,0.4,0.01","0,0,-89",1],[1780128341,6,"-6,0,0",0,1],[-1889091597,0,"-6,0,0",0,1],[-1423939494,1,"-6,2,0","0,0,90",1],[1583887730,6,"-6,2,0",0,1],[-457560855,6,"-6,2,-0.01",0,1],[-750104796,0,"-6,2,0",0,1],[-1423939494,1,"-6,4,0","0,0,90",1],[1780128341,6,"-6,4,0",0,1],[-1889091597,0,"-6,4,0",0,1],[-1423939494,1,"-6,6,0","0,0,90",1],[1720990545,3,"-6.01,6,0.02","0,0,180",1],[1780128341,6,"-6,6,0",0,1],[-1731931489,10,"-6,6,0","0,0,-180",1],[-1889091597,0,"-6,6,0",0,1],[-1423939494,1,"-6,8,0","0,0,90",1],[1583887730,6,"-6,8,0",0,1],[-1120035952,2,"-6,8,0","0,0,-90",1],[-457560855,6,"-6,8,-0.01",0,1],[-750104796,0,"-6,8,0",0,1],[1698684062,22,"-6,10,0","0,0,90",1],[1424426485,0,"-6,10,0","0,0,180",1],[-573669520,0,"-6,9.5,0","0,0,-180",1],[1721837929,0,"-6,10,0",0,1],[-1120035952,2,"-6,10,0","0,0,90",1],[-1889091597,0,"-6,10,0",0,1],[1698684062,22,"-6,12,0","0,0,90",1],[-932476892,0,"-6,12,-0.5",0,1],[1721837929,0,"-6,12,0",0,1],[-1889091597,0,"-6,12,0",0,1],[1698684062,22,"-6,14,0","0,0,90",1],[-1889091597,0,"-6,14,0","0,0,-90",1],[-457560855,3,"-6,14,-0.01",0,1],[-750104796,0,"-6,14,0",0,1],[-1423939494,1,"-4,-8,0","0,0,90",1],[-1046039605,0,"-4.09,-8.23,0.01","0,0,-3",1],[1424426485,0,"-4,-8,0","0,0,90",1],[-1889091597,0,"-4,-8,0","0,0,90",1],[-1423939494,1,"-4,-6,0","0,0,90",1],[-1423939494,1,"-4,-4,0","0,0,90",1],[-1423939494,1,"-4,-2,0","0,0,90",1],[-1423939494,1,"-4,0,0","0,0,90",1],[-1423939494,1,"-4,2,0","0,0,90",1],[-1423939494,1,"-4,4,0","0,0,90",1],[1720990545,3,"-4,3.99,0.02","0,0,-90",1],[-98687819,0,"-4,4.93,0.7","90,0,0",1],[-278633087,0,"-4,4,0","0,0,-90",1],[-1731931489,10,"-4,4,0","0,0,-90",1],[-1423939494,1,"-4,6,0","0,0,90",1],[-1731931489,10,"-4,6,0","0,0,-180",1],[-1731931489,10,"-4,6,0","0,0,-90",1],[-1731931489,10,"-4,6,0","0,0,90",1],[-1731931489,10,"-4,6,0",0,1],[-1423939494,1,"-4,8,0","0,0,90",1],[1424426485,0,"-4,8,0","0,0,-90",1],[1720990545,3,"-4,8.01,0.02","0,0,90",1],[-709927976,5,"-4.05,8.17,0.01","0,0,155",1],[-1120035952,2,"-4,8,0","0,0,-90",1],[-1731931489,10,"-4,8,0","0,0,90",1],[1698684062,22,"-4,10,0","0,0,90",1],[1424426485,0,"-4,10,0","0,0,90",1],[1721837929,0,"-4,10,0","0,0,90",1],[-1285351612,7,"-4,9.07,1.2","90,0,-180",1],[-1120035952,2,"-4,10,0","0,0,90",1],[1698684062,22,"-4,12,0","0,0,90",1],[1698684062,22,"-4,14,0","0,0,90",1],[-1506094293,0,"-4,14,0","0,0,-90",1],[-1889091597,0,"-4,14,0","0,0,-90",1],[-1423939494,1,"-2,-12,0","0,0,90",1],[1424426485,0,"-2,-12,0",0,1],[-1120035952,0,"-2,-12,0","0,0,90",1],[-1120035952,0,"-2,-12,0",0,1],[-1423939494,1,"-2,-10,0","0,0,90",1],[1424426485,0,"-2,-10,0",0,1],[-98687819,0,"-2.93,-10,0.7","90,0,90",1],[-92963831,21,"-2.93,-10,1.4","0,0,90",1],[-1120035952,0,"-2,-10,0",0,1],[-1423939494,1,"-2,-8,0","0,0,90",1],[-1423939494,1,"-2,-6,0","0,0,90",1],[-1423939494,1,"-2,-4,0","0,0,90",1],[-1423939494,1,"-2,-2,0","0,0,90",1],[-1423939494,1,"-2,0,0","0,0,90",1],[-1423939494,1,"-2,2,0","0,0,90",1],[-346061000,0,"-2.32,1.75,0.01","0,0,-77",1],[-1423939494,1,"-2,4,0","0,0,90",1],[-1423939494,1,"-2,6,0","0,0,90",1],[-452199787,0,"-2.17,5.95,0.01","0,0,-115",1],[1720990545,3,"-1.99,6,0.02",0,1],[1621391584,21,"-2.87,6,1.65","0,0,90",1],[-1731931489,10,"-2,6,0",0,1],[-1423939494,1,"-2,8,0","0,0,90",1],[1698684062,1,"-2,10,0","0,0,90",1],[1698684062,1,"-2,12,0","0,0,90",1],[1698684062,1,"-2,14,0","0,0,90",1],[-1889091597,0,"-2,14,0","0,0,-90",1],[-1423939494,1,"0,-12,0","0,0,90",1],[-822900180,0,"0,-12.945,1.89","0,0,-180",1],[-1120035952,0,"0,-12,0","0,0,90",1],[-1423939494,1,"0,-10,0","0,0,90",1],[-1423939494,1,"0,-8,0","0,0,90",1],[-1423939494,1,"0,-6,0","0,0,90",1],[-1423939494,1,"0,-4,0","0,0,90",1],[-1423939494,1,"0,-2,0","0,0,90",1],[-1423939494,1,0,"0,0,90",1],[-1423939494,1,"0,2,0","0,0,90",1],[-1423939494,1,"0,4,0","0,0,90",1],[-1423939494,1,"0,6,0","0,0,90",1],[-1423939494,1,"0,8,0","0,0,90",1],[1698684062,1,"0,10,0","0,0,90",1],[1698684062,1,"0,12,0","0,0,90",1],[1698684062,1,"0,14,0","0,0,90",1],[553155627,0,"0,14.5,0",0,1],[-1889091597,0,"0,14,0","0,0,-90",1],[-1423939494,1,"2,-12,0","0,0,90",1],[1720990545,10,"1.99,-12,0.02","0,0,180",1],[-1120035952,0,"2,-12,0","0,0,-180",1],[-1120035952,0,"2,-12,0","0,0,90",1],[-1423939494,1,"2,-10,0","0,0,90",1],[1720990545,10,"1.99,-10,0.02","0,0,180",1],[-1120035952,0,"2,-10,0","0,0,-180",1],[-1423939494,1,"2,-8,0","0,0,90",1],[-1423939494,1,"2,-6,0","0,0,90",1],[-1423939494,1,"2,-4,0","0,0,90",1],[-688857505,0,"1.91,-4.31,0.01","0,0,153",1],[-1423939494,1,"2,-2,0","0,0,90",1],[-1423939494,1,"2,0,0","0,0,90",1],[-1423939494,1,"2,2,0","0,0,90",1],[-1423939494,1,"2,4,0","0,0,90",1],[-1423939494,1,"2,6,0","0,0,90",1],[-1423939494,1,"2,8,0","0,0,90",1],[1698684062,1,"2,10,0","0,0,90",1],[1698684062,1,"2,12,0","0,0,90",1],[1698684062,1,"2,14,0","0,0,90",1],[-1889091597,0,"2,14,0","0,0,-90",1],[-164757900,1,"4,-8,0.007","0,0,90",1],[1720990545,10,"4,-7.99,0.02","0,0,90",1],[1016348103,21,"4,-8.81,0.32","0,0,-180",1],[-1889091597,0,"4,-8,0","0,0,90",1],[-164757900,6,"4,-6,0.007","0,0,90",1],[-709927976,0,"3.69,-5.91,0.01","0,0,63",1],[-164757900,1,"4,-4,0.007","0,0,90",1],[-573669520,0,"4,-3.5,0",0,1],[1147535080,21,"4,-3.08,1",0,1],[-1215170839,0,"4,-3.08,1.6",0,1],[-1889091597,2,"4,-4,0","0,0,-90",1],[-164757900,1,"4,-2,0.007","0,0,90",1],[-346061000,0,"3.93,-1.89,0.01","0,0,-65",1],[-573669520,0,"4,-2.5,0","0,0,-180",1],[1621391584,21,"4,-2.87,1.65","0,0,-180",1],[-1889091597,2,"4,-2,0","0,0,90",1],[-164757900,6,"4,0,0.007","0,0,90",1],[-164757900,1,"4,2,0.007","0,0,90",1],[1275080553,21,"4,2.92,1.7",0,1],[-1889091597,2,"4,2,0","0,0,-90",1],[-164757900,1,"4,4,0.007","0,0,90",1],[1621391584,21,"4,3.13,1.65","0,0,-180",1],[-1889091597,2,"4,4,0","0,0,90",1],[-164757900,6,"4,6,0.007","0,0,90",1],[-164757900,1,"4,8,0.007","0,0,90",1],[1424426485,0,"4,8,0","0,0,-90",1],[337341755,1,"4,8.93,0.9",0,1],[-1120035952,2,"4,8,0","0,0,-90",1],[1698684062,22,"4,10,0","0,0,90",1],[-1120035952,2,"4,10,0","0,0,90",1],[1698684062,22,"4,12,0","0,0,90",1],[1698684062,22,"4,14,0","0,0,90",1],[-1889091597,0,"4,14,0","0,0,-90",1],[-164757900,1,"6,-8,0.007","0,0,90",1],[1720990545,10,"6,-7.99,0.02","0,0,90",1],[-406357375,0,"6,-8.54,0","0,0,-180",1],[-1889091597,0,"6,-8,0","0,0,90",1],[-164757900,6,"6,-6,0.007","0,0,90",1],[-1916318711,0,"6.32,-5.75,0.01","0,0,103",1],[-164757900,1,"6,-4,0.007","0,0,90",1],[-394629460,2,"6,-4,0","0,0,-90",1],[-164757900,1,"6,-2,0.007","0,0,90",1],[-394629460,2,"6,-2,0","0,0,90",1],[-164757900,6,"6,0,0.007","0,0,90",1],[-709927976,0,"5.69,0.33,0.01","0,0,-27",1],[-164757900,1,"6,2,0.007","0,0,90",1],[-394629460,2,"6,2,0","0,0,-90",1],[-164757900,1,"6,4,0.007","0,0,90",1],[-394629460,2,"6,4,0","0,0,90",1],[-164757900,6,"6,6,0.007","0,0,90",1],[-164757900,1,"6,8,0.007","0,0,90",1],[-452199787,0,"5.86,7.77,0.01","0,0,-63",1],[-2099396934,0,"6,8.5,0",0,1],[-1120035952,2,"6,8,0","0,0,-90",1],[1698684062,22,"6,10,0","0,0,90",1],[-1120035952,2,"6,10,0","0,0,90",1],[1698684062,22,"6,12,0","0,0,90",1],[-898844432,0,"6.3,12,0","0,0,90",1],[1698684062,22,"6,14,0","0,0,90",1],[-1889091597,0,"6,14,0","0,0,-90",1],[-164757900,1,"8,-8,0.007","0,0,90",1],[1720990545,10,"7.99,-8,0.02","0,0,180",1],[1720990545,10,"8,-7.99,0.02","0,0,90",1],[1621391584,21,"8,-8.87,1.65","0,0,-180",1],[-1889091597,0,"8,-8,0","0,0,-180",1],[-1889091597,0,"8,-8,0","0,0,90",1],[-164757900,6,"8,-6,0.007","0,0,90",1],[1720990545,10,"7.99,-6,0.02","0,0,180",1],[328474980,0,"8.54,-6,0","0,0,-90",1],[-1889091597,0,"8,-6,0","0,0,-180",1],[-164757900,1,"8,-4,0.007","0,0,90",1],[1720990545,10,"7.99,-4,0.02","0,0,180",1],[-1832931250,0,"8,-3.07,1.4",0,1],[-1889091597,0,"8,-4,0","0,0,-180",1],[-1889091597,2,"8,-4,0","0,0,-90",1],[-164757900,1,"8,-2,0.007","0,0,90",1],[1720990545,10,"7.99,-2,0.02","0,0,180",1],[-1889091597,0,"8,-2,0","0,0,-180",1],[-1889091597,2,"8,-2,0","0,0,90",1],[-164757900,6,"8,0,0.007","0,0,90",1],[1720990545,10,"7.99,0,0.02","0,0,180",1],[-2099396934,0,"8.5,0,0","0,0,-90",1],[-1889091597,0,"8,0,0","0,0,-180",1],[-164757900,1,"8,2,0.007","0,0,90",1],[1720990545,10,"7.99,2,0.02","0,0,180",1],[337341755,1,"8,2.93,0.9",0,1],[-1889091597,0,"8,2,0","0,0,-180",1],[-1889091597,2,"8,2,0","0,0,-90",1],[-164757900,1,"8,4,0.007","0,0,90",1],[1720990545,10,"7.99,4,0.02","0,0,180",1],[-452199787,0,"8,3.07,2.2","90,0,-180",1],[-1889091597,0,"8,4,0","0,0,-180",1],[-1889091597,2,"8,4,0","0,0,90",1],[-164757900,6,"8,6,0.007","0,0,90",1],[1720990545,10,"7.99,6,0.02","0,0,180",1],[328474980,0,"8.54,6,0","0,0,-90",1],[-1889091597,0,"8,6,0","0,0,-180",1],[-164757900,1,"8,8,0.007","0,0,90",1],[1720990545,10,"7.99,8,0.02","0,0,180",1],[-1889091597,0,"8,8,0","0,0,-180",1],[-1120035952,2,"8,8,0","0,0,-90",1],[1698684062,22,"8,10,0","0,0,90",1],[-1889091597,0,"8,10,0","0,0,-180",1],[-1120035952,2,"8,10,0","0,0,90",1],[1698684062,22,"8,12,0","0,0,90",1],[-1889091597,0,"8,12,0","0,0,-180",1],[1698684062,22,"8,14,0","0,0,90",1],[-1889091597,0,"8,14,0","0,0,-180",1],[-1889091597,0,"8,14,0","0,0,-90",1],[1182111617,1,"-14,-8,3.05",0,1],[2030240800,2,"-14,-8,3.06","0,0,90",1],[-1046039605,5,"-14,-8.93,4.55","90,0,-180",1],[-1474858684,0,"-14,-8,3.05","0,0,90",1],[-1474858684,0,"-14,-8,3.05",0,1],[1182111617,1,"-14,-6,3.05",0,1],[2030240800,2,"-14,-6,3.06","0,0,90",1],[-1474858684,0,"-14,-6,3.05",0,1],[1182111617,1,"-14,-4,3.05",0,1],[2030240800,2,"-14,-4,3.06","0,0,90",1],[-124423142,0,"-14.001,-4,3.05",0,1],[965480654,0,"-14,-4,3.05",0,1],[1182111617,1,"-14,-2,3.05",0,1],[2030240800,2,"-14,-2,3.06","0,0,90",1],[-1474858684,0,"-14,-2,3.05","0,0,-90",1],[-1474858684,0,"-14,-2,3.05",0,1],[1182111617,1,"-12,-8,3.05",0,1],[2030240800,2,"-12,-8,3.06","0,0,90",1],[-921053992,0,"-12,-7.28,3.05",0,1],[-1474858684,0,"-12,-8,3.05","0,0,90",1],[1182111617,1,"-12,-6,3.05",0,1],[2030240800,2,"-12,-6,3.06","0,0,90",1],[-1730283893,1,"-12,-6,3.05",0,1],[1182111617,1,"-12,-4,3.05",0,1],[2030240800,2,"-12,-4,3.06","0,0,90",1],[1182111617,1,"-12,-2,3.05",0,1],[2030240800,2,"-12,-2,3.06","0,0,90",1],[1428702884,21,"-12,-1.07,4.95",0,1],[-1474858684,0,"-12,-2,3.05","0,0,-90",1],[1182111617,1,"-10,-8,3.05",0,1],[2030240800,2,"-10,-8,3.06","0,0,90",1],[-1474858684,0,"-10,-8,3.05","0,0,-180",1],[-1474858684,0,"-10,-8,3.05","0,0,90",1],[1182111617,1,"-10,-6,3.05",0,1],[2030240800,2,"-10,-6,3.06","0,0,90",1],[1488902800,0,"-9.07,-6,4.5","0,0,-90",1],[-1474858684,0,"-10,-6,3.05","0,0,-180",1],[1182111617,1,"-10,-4,3.05",0,1],[2030240800,2,"-10,-4,3.06","0,0,90",1],[1859061291,0,"-10,-4,3.05","0,0,-180",1],[1182111617,1,"-10,-2,3.05",0,1],[2030240800,2,"-10,-2,3.06","0,0,90",1],[-1675368254,5,"-9.07,-2,3.55","90,0,-90",1],[-1474858684,0,"-10,-2,3.05","0,0,-180",1],[-1474858684,0,"-10,-2,3.05","0,0,-90",1],[1182111617,1,"-10,0,3.05",0,1],[2030240800,2,"-10,0,3.06","0,0,90",1],[-1771756887,21,"-10.92,0,4.65","0,0,90",1],[-1474858684,0,"-10,0,3.05","0,0,90",1],[-1474858684,0,"-10,0,3.05",0,1],[1182111617,1,"-10,2,3.05",0,1],[2030240800,2,"-10,2,3.06","0,0,90",1],[-124423142,0,"-10.001,2,3.05",0,1],[965480654,0,"-10,2,3.05",0,1],[1182111617,1,"-10,4,3.05",0,1],[2030240800,2,"-10,4,3.06","0,0,90",1],[-1766954369,21,"-10,4.69,4.05",0,1],[1295418631,21,"-10.92,4,4.75","0,0,90",1],[-1474858684,0,"-10,4,3.05","0,0,-90",1],[-1474858684,0,"-10,4,3.05",0,1],[1182111617,1,"-8,-8,3.05",0,1],[2030240800,2,"-8,-8,3.06","0,0,90",1],[-1916318711,5,"-8,-8.93,4.05","90,0,-180",1],[-1320876379,0,"-7,-8.65,4.206","0,0,-90",false],[1859061291,0,"-8,-8,3.05","0,0,-180",1],[-1474858684,0,"-8,-8,3.05","0,0,90",1],[-1474858684,0,"-8,-8,3.05",0,1],[1182111617,1,"-8,-6,3.05",0,1],[2030240800,2,"-8,-6,3.06","0,0,90",1],[506942152,21,"-8.92,-6,4.65","0,0,90",1],[-1474858684,0,"-8,-6,3.05","0,0,-180",1],[-1474858684,0,"-8,-6,3.05",0,1],[1182111617,1,"-8,-4,3.05",0,1],[2030240800,2,"-8,-4,3.06","0,0,90",1],[-1474858684,0,"-8,-4,3.05","0,0,-180",1],[1647181300,0,"-9,-4.65,4.21","0,0,90",false],[-457560855,2,"-8,-4,3.04",0,1],[1859061291,0,"-8,-4,3.05",0,1],[1182111617,1,"-8,-2,3.05",0,1],[2030240800,2,"-8,-2,3.06","0,0,90",1],[-1474858684,0,"-8,-2,3.05","0,0,-180",1],[1647181300,0,"-8.65,-1,4.21",0,false],[-457560855,2,"-8,-2,3.04","0,0,-90",1],[1754036634,0,"-8,-2,3.05","0,0,-90",1],[-1474858684,0,"-8,-2,3.05",0,1],[1182111617,1,"-8,0,3.05",0,1],[2030240800,2,"-8,0,3.06","0,0,90",1],[-1474858684,0,"-8,0,3.05","0,0,-180",1],[1859061291,0,"-8,0,3.05","0,0,90",1],[1182111617,1,"-8,2,3.05",0,1],[2030240800,2,"-8,2,3.06","0,0,90",1],[-709927976,5,"-7.79,1.62,3.06","0,0,-20",1],[-1730283893,1,"-8,2,3.05","0,0,-180",1],[965480654,0,"-8,2,3.05","0,0,-180",1],[1182111617,1,"-8,4,3.05",0,1],[2030240800,2,"-8,4,3.06","0,0,90",1],[-1474858684,0,"-8,4,3.05","0,0,-180",1],[-1474858684,0,"-8,4,3.05","0,0,-90",1],[1333637402,0,"-6,-8,6.047","-180,0,0",1],[566724225,0,"-6,-8,3.05","0,0,90",1],[-1285351612,0,"-6,-8.93,4.25","90,0,-180",1],[-1832931250,0,"-6,-8.93,4.45","0,0,-180",1],[1780128341,6,"-6,-8,5.96",0,1],[974447183,0,"-6,-8,3.05","0,0,-180",1],[-1889091597,0,"-6,-8,3.05","0,0,90",1],[-457560855,6,"-6,-8,3.04",0,1],[-750104796,0,"-6,-8,3.05",0,1],[1333637402,0,"-6,-6,6.047","-180,0,0",1],[566724225,0,"-6,-6,3.05","0,0,90",1],[1780128341,6,"-6,-6,5.96",0,1],[-1046039605,0,"-6.93,-6,4.55","90,0,90",1],[974447183,0,"-6,-6,3.05","0,0,-180",1],[-1889091597,0,"-6,-6,3.05",0,1],[1333637402,0,"-6,-4,6.047","-180,0,0",1],[1780128341,6,"-6,-4,5.96",0,1],[-1889091597,0,"-6,-4,3.05",0,1],[1333637402,0,"-6,-2,6.047","-180,0,0",1],[1780128341,6,"-6,-2,5.96",0,1],[-451198589,0,"-6,-2,2.55",0,1],[-1889091597,0,"-6,-2,3.05",0,1],[1333637402,0,"-6,0,6.047","-180,0,0",1],[1780128341,6,"-6,0,5.96",0,1],[-1889091597,0,"-6,0,3.05",0,1],[1333637402,0,"-6,2,6.047","-180,0,0",1],[1780128341,6,"-6,2,5.96",0,1],[-394629460,0,"-6,2,3.05",0,1],[1333637402,0,"-6,4,6.047","-180,0,0",1],[1780128341,6,"-6,4,5.96",0,1],[-452199787,0,"-6.93,4,5.25","90,0,90",1],[-1889091597,0,"-6,4,3.05",0,1],[1333637402,0,"-6,6,6.047","-180,0,0",1],[1780128341,6,"-6,6,5.96",0,1],[-1730283893,1,"-6,6,3.05","0,0,90",1],[-1731931489,10,"-6,6,3.05","0,0,-180",1],[-1889091597,0,"-6,6,3.05",0,1],[1333637402,0,"-6,8,6.047","-180,0,0",1],[946556158,0,"-6,8,3.01","0,0,-90",1],[1780128341,6,"-6,8,5.96",0,1],[-1120035952,2,"-6,8,3.05","0,0,-90",1],[-1889091597,0,"-6,8,3.05",0,1],[1698684062,0,"-6,10,6.047","-180,0,0",1],[946556158,0,"-6,10,3.01","0,0,90",1],[946556158,0,"-6,10,3.01",0,1],[-1120035952,2,"-6,10,3.05","0,0,90",1],[-1889091597,0,"-6,10,3.05",0,1],[1698684062,0,"-6,12,6.047","-180,0,0",1],[946556158,0,"-6,12,3.01",0,1],[-1889091597,0,"-6,12,3.05",0,1],[1698684062,0,"-6,14,6.047","-180,0,0",1],[946556158,0,"-6,14,3.01",0,1],[-1889091597,0,"-6,14,3.05","0,0,-90",1],[-1889091597,0,"-6,14,3.05",0,1],[1333637402,0,"-4,-8,6.047","-180,0,0",1],[-1889091597,0,"-4,-8,3.05","0,0,90",1],[974447183,0,"-4,-8,3.05",0,1],[1333637402,0,"-4,-6,6.047","-180,0,0",1],[974447183,0,"-4,-6,3.05",0,1],[1333637402,0,"-4,-4,6.047","-180,0,0",1],[1333637402,0,"-4,-2,6.047","-180,0,0",1],[1333637402,0,"-4,0,6.047","-180,0,0",1],[1333637402,0,"-4,2,6.047","-180,0,0",1],[1333637402,0,"-4,4,6.047","-180,0,0",1],[-1731931489,10,"-4,4,3.05","0,0,-90",1],[1333637402,0,"-4,6,6.047","-180,0,0",1],[-1731931489,10,"-4,6,3.05","0,0,-180",1],[-1731931489,10,"-4,6,3.05","0,0,-90",1],[-1731931489,10,"-4,6,3.05","0,0,90",1],[-1731931489,10,"-4,6,3.05",0,1],[1333637402,0,"-4,8,6.047","-180,0,0",1],[946556158,0,"-4,8,3.01","0,0,-90",1],[-1120035952,2,"-4,8,3.05","0,0,-90",1],[-1731931489,10,"-4,8,3.05","0,0,90",1],[1959293990,11,"-4,10,3.05",0,1],[946556158,0,"-4,10,3.01","0,0,90",1],[-1120035952,2,"-4,10,3.05","0,0,90",1],[1498660157,11,"-4,12,3.05",0,1],[-1730283893,2,"-4,12,3.05","0,0,90",1],[1959293990,11,"-4,14,3.05",0,1],[109839468,0,"-4,14,2.55","0,0,-90",1],[-1889091597,0,"-4,14,3.05","0,0,-90",1],[1333637402,0,"-2,-12,6.047","-180,0,0",1],[-1120035952,0,"-2,-12,3.05","0,0,90",1],[-1120035952,0,"-2,-12,3.05",0,1],[1333637402,0,"-2,-10,6.047","-180,0,0",1],[-1120035952,0,"-2,-10,3.05",0,1],[1333637402,0,"-2,-8,6.047","-180,0,0",1],[1333637402,0,"-2,-6,6.047","-180,0,0",1],[1333637402,0,"-2,-4,6.047","-180,0,0",1],[1333637402,0,"-2,-2,6.047","-180,0,0",1],[1333637402,0,"-2,0,6.047","-180,0,0",1],[1333637402,0,"-2,2,6.047","-180,0,0",1],[1333637402,0,"-2,4,6.047","-180,0,0",1],[1333637402,0,"-2,6,6.047","-180,0,0",1],[-1731931489,10,"-2,6,3.05",0,1],[1333637402,0,"-2,8,6.047","-180,0,0",1],[946556158,0,"-2,8,3.01","0,0,-90",1],[-1120035952,2,"-2,8,3.05","0,0,-90",1],[1698684062,0,"-2,10,6.047","-180,0,0",1],[946556158,0,"-2,10,3.01","0,0,90",1],[-1120035952,2,"-2,10,3.05","0,0,90",1],[1698684062,0,"-2,12,6.047","-180,0,0",1],[1698684062,0,"-2,14,6.047","-180,0,0",1],[-1889091597,0,"-2,14,3.05","0,0,-90",1],[1333637402,0,"0,-12,6.047","-180,0,0",1],[-1120035952,0,"0,-12,3.05","0,0,90",1],[1333637402,0,"0,-10,6.047","-180,0,0",1],[1333637402,0,"0,-8,6.047","-180,0,0",1],[1333637402,0,"0,-6,6.047","-180,0,0",1],[-1730283893,1,"0,-6,3.05","0,0,-180",1],[1333637402,0,"0,-4,6.047","-180,0,0",1],[1333637402,0,"0,-2,6.047","-180,0,0",1],[1333637402,0,"0,0,6.047","-180,0,0",1],[517919269,20,"0,0,6.03",0,1],[1333637402,0,"0,2,6.047","-180,0,0",1],[1333637402,0,"0,4,6.047","-180,0,0",1],[-1730283893,1,"0,4,3.05","0,0,-180",1],[1333637402,0,"0,6,6.047","-180,0,0",1],[1333637402,0,"0,8,6.047","-180,0,0",1],[946556158,0,"0,8,3.01","0,0,-90",1],[-628282265,0,"0,8,2.55","0,0,-90",1],[-1120035952,2,"0,8,3.05","0,0,-90",1],[1698684062,0,"0,10,6.047","-180,0,0",1],[946556158,0,"0,10,3.01","0,0,90",1],[-1120035952,2,"0,10,3.05","0,0,90",1],[1698684062,0,"0,12,6.047","-180,0,0",1],[517919269,20,"0,12,6.03",0,1],[1698684062,0,"0,14,6.047","-180,0,0",1],[-1889091597,0,"0,14,3.05","0,0,-90",1],[1333637402,0,"2,-12,6.047","-180,0,0",1],[168901740,21,"2,-12.65,5.97","0,0,-180",1],[-1120035952,0,"2,-12,3.05","0,0,-180",1],[-1120035952,0,"2,-12,3.05","0,0,90",1],[1333637402,0,"2,-10,6.047","-180,0,0",1],[1161501201,21,"2.93,-10,3.38","0,0,-90",1],[-1120035952,0,"2,-10,3.05","0,0,-180",1],[1333637402,0,"2,-8,6.047","-180,0,0",1],[1333637402,0,"2,-6,6.047","-180,0,0",1],[1333637402,0,"2,-4,6.047","-180,0,0",1],[1333637402,0,"2,-2,6.047","-180,0,0",1],[1333637402,0,"2,0,6.047","-180,0,0",1],[1333637402,0,"2,2,6.047","-180,0,0",1],[1333637402,0,"2,4,6.047","-180,0,0",1],[1333637402,0,"2,6,6.047","-180,0,0",1],[1333637402,0,"2,8,6.047","-180,0,0",1],[168901740,21,"2,8.65,5.97",0,1],[946556158,0,"2,8,3.01","0,0,-90",1],[-1120035952,2,"2,8,3.05","0,0,-90",1],[1698684062,0,"2,10,6.047","-180,0,0",1],[-688857505,7,"2,9.07,4.75","90,0,-180",1],[946556158,0,"2,10,3.01","0,0,90",1],[-1120035952,2,"2,10,3.05","0,0,90",1],[1698684062,0,"2,12,6.047","-180,0,0",1],[1698684062,0,"2,14,6.047","-180,0,0",1],[-709927976,7,"2,14.93,4.15","90,0,0",1],[-1889091597,0,"2,14,3.05","0,0,-90",1],[1333637402,0,"4,-8,6.047","-180,0,0",1],[-1889091597,0,"4,-8,3.05","0,0,90",1],[1333637402,0,"4,-6,6.047","-180,0,0",1],[1722749486,16,"4,-6,3.05","0,0,90",1],[1333637402,0,"4,-4,6.047","-180,0,0",1],[-1889091597,2,"4,-4,3.05","0,0,-90",1],[1333637402,0,"4,-2,6.047","-180,0,0",1],[-1675368254,0,"4,-2.93,3.55","90,0,-180",1],[-1889091597,2,"4,-2,3.05","0,0,90",1],[1333637402,0,"4,0,6.047","-180,0,0",1],[1722749486,16,"4,0,3.05","0,0,90",1],[1333637402,0,"4,2,6.047","-180,0,0",1],[-1889091597,2,"4,2,3.05","0,0,-90",1],[1333637402,0,"4,4,6.047","-180,0,0",1],[-452199787,0,"4,3.07,5.25","90,0,-180",1],[-1889091597,2,"4,4,3.05","0,0,90",1],[1333637402,0,"4,6,6.047","-180,0,0",1],[1722749486,16,"4,6,3.05","0,0,90",1],[1333637402,0,"4,8,6.047","-180,0,0",1],[946556158,0,"4,8,3.01","0,0,-90",1],[1161501201,21,"4,8.93,5.69",0,1],[-1120035952,2,"4,8,3.05","0,0,-90",1],[1698684062,0,"4,10,6.047","-180,0,0",1],[946556158,0,"4,10,3.01","0,0,90",1],[-1120035952,2,"4,10,3.05","0,0,90",1],[1698684062,0,"4,12,6.047","-180,0,0",1],[1698684062,0,"4,14,6.047","-180,0,0",1],[-1889091597,0,"4,14,3.05","0,0,-90",1],[1333637402,0,"6,-8,6.047","-180,0,0",1],[-1889091597,0,"6,-8,3.05","0,0,90",1],[1333637402,0,"6,-6,6.047","-180,0,0",1],[1333637402,0,"6,-4,6.047","-180,0,0",1],[-932476892,0,"6,-4,2.55","0,0,-90",1],[-1889091597,2,"6,-4,3.05","0,0,-90",1],[1333637402,0,"6,-2,6.047","-180,0,0",1],[-1889091597,2,"6,-2,3.05","0,0,90",1],[1333637402,0,"6,0,6.047","-180,0,0",1],[1333637402,0,"6,2,6.047","-180,0,0",1],[-1889091597,2,"6,2,3.05","0,0,-90",1],[1333637402,0,"6,4,6.047","-180,0,0",1],[-451198589,0,"6,4,2.55","0,0,90",1],[-1889091597,2,"6,4,3.05","0,0,90",1],[1333637402,0,"6,6,6.047","-180,0,0",1],[1333637402,0,"6,8,6.047","-180,0,0",1],[-1916318711,0,"6,8.93,4.05","90,0,0",1],[946556158,0,"6,8,3.01","0,0,-90",1],[-1120035952,2,"6,8,3.05","0,0,-90",1],[1959293990,11,"6,10,3.05",0,1],[946556158,0,"6,10,3.01","0,0,90",1],[-1120035952,2,"6,10,3.05","0,0,90",1],[1498660157,11,"6,12,3.05",0,1],[1959293990,11,"6,14,3.05",0,1],[-1889091597,0,"6,14,3.05","0,0,-90",1],[1333637402,0,"8,-8,6.047","-180,0,0",1],[-1675368254,0,"8.93,-8,3.55","90,0,-90",1],[-1889091597,0,"8,-8,3.05","0,0,-180",1],[-1889091597,0,"8,-8,3.05","0,0,90",1],[1333637402,0,"8,-6,6.047","-180,0,0",1],[1161501201,21,"8.93,-6,5.69","0,0,-90",1],[1722749486,16,"8,-6,3.05","0,0,90",1],[-1889091597,0,"8,-6,3.05","0,0,-180",1],[1333637402,0,"8,-4,6.047","-180,0,0",1],[2101346618,0,"8,-4,3.05","0,0,180",1],[-1889091597,0,"8,-4,3.05","0,0,-180",1],[-1889091597,2,"8,-4,3.05","0,0,-90",1],[1333637402,0,"8,-2,6.047","-180,0,0",1],[-1889091597,0,"8,-2,3.05","0,0,-180",1],[-1889091597,2,"8,-2,3.05","0,0,90",1],[1333637402,0,"8,0,6.047","-180,0,0",1],[-1675368254,0,"8.93,0,3.55","90,0,-90",1],[1161501201,21,"8.93,0,5.69","0,0,-90",1],[-1916318711,0,"8.93,0,4.05","90,0,-90",1],[1722749486,16,"8,0,3.05","0,0,90",1],[-1889091597,0,"8,0,3.05","0,0,-180",1],[1333637402,0,"8,2,6.047","-180,0,0",1],[-1889091597,0,"8,2,3.05","0,0,-180",1],[-1889091597,2,"8,2,3.05","0,0,-90",1],[1333637402,0,"8,4,6.047","-180,0,0",1],[946556158,0,"8,4,3.01","0,0,180",1],[-1889091597,0,"8,4,3.05","0,0,-180",1],[-1889091597,2,"8,4,3.05","0,0,90",1],[1333637402,0,"8,6,6.047","-180,0,0",1],[946556158,0,"8,6,3.01","0,0,180",1],[1161501201,21,"8.93,6,5.69","0,0,-90",1],[1722749486,16,"8,6,3.05","0,0,90",1],[-1889091597,0,"8,6,3.05","0,0,-180",1],[1333637402,0,"8,8,6.047","-180,0,0",1],[946556158,0,"8,8,3.01","0,0,180",1],[946556158,0,"8,8,3.01","0,0,-90",1],[-1889091597,0,"8,8,3.05","0,0,-180",1],[-1120035952,2,"8,8,3.05","0,0,-90",1],[1698684062,0,"8,10,6.047","-180,0,0",1],[946556158,0,"8,10,3.01","0,0,90",1],[-1889091597,0,"8,10,3.05","0,0,-180",1],[-1120035952,2,"8,10,3.05","0,0,90",1],[1698684062,0,"8,12,6.047","-180,0,0",1],[-1889091597,0,"8,12,3.05","0,0,-180",1],[1698684062,0,"8,14,6.047","-180,0,0",1],[-1889091597,0,"8,14,3.05","0,0,-180",1],[-1889091597,0,"8,14,3.05","0,0,-90",1]]}', 'data:image/webp;base64,UklGRv4RAABXRUJQVlA4WAoAAAAgAAAA3wEADQEASUNDUBgCAAAAAAIYAAAAAAQwAABtbnRyUkdCIFhZWiAAAAAAAAAAAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQAA9tYAAQAAAADTLQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNjAAAA8AAAAHRyWFlaAAABZAAAABRnWFlaAAABeAAAABRiWFlaAAABjAAAABRyVFJDAAABoAAAAChnVFJDAAABoAAAAChiVFJDAAABoAAAACh3dHB0AAAByAAAABRjcHJ0AAAB3AAAADxtbHVjAAAAAAAAAAEAAAAMZW5VUwAAAFgAAAAcAHMAUgBHAEIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAFhZWiAAAAAAAABvogAAOPUAAAOQWFlaIAAAAAAAAGKZAAC3hQAAGNpYWVogAAAAAAAAJKAAAA+EAAC2z3BhcmEAAAAAAAQAAAACZmYAAPKnAAANWQAAE9AAAApbAAAAAAAAAABYWVogAAAAAAAA9tYAAQAAAADTLW1sdWMAAAAAAAAAAQAAAAxlblVTAAAAIAAAABwARwBvAG8AZwBsAGUAIABJAG4AYwAuACAAMgAwADEANlZQOCDADwAAEG8AnQEq4AEOAT6dTKJLpaQjoqSxyiCwE4lpbtzh6AMw9qHWZf/fN/yv9U3mzmcsWezPyRydb9iAD8781abj+waVeIlPC97PUO6ZHo5ft2P0ALLSryfLpErsBTpDHJHLOFfBBvYLDjS2u7FnZg26quRbR8Nuq3F6y5RpplMJ9D8LJ2Gj5RMmyep5XwhwtARAMOVPPyDxWUTFp78wbdVTt3PbTv2jFY/SRarBanX9n6/4H/4A0cfF5EnpWJcgoA0w+b3V0/Kld0ojVRK3HwAW0yOidegYmSAlIG5fYlcWqe6BE1Up2ctDh+cjZ0Jb04vvz+H3pgTLfBVeT4tlmVJ7sNiorq+HqJHzut8zwncca9dKJCHronQfZ7yPjIH0TaN5XmKRO3NHbK/wiNASM9BNUTHGbb28RhPfmBiJv6R2LxrVukE4kMRAx8P+MxaZmwuVY20PBCsKQwFak7QexFPkBLZ7fX//qIpJJv2biM160jf+Iizr4JTvj5JqLxcCriWf6gRm3FHscdQhzvNt+8NKLm16B6XMJa/vKrk+G5WRp//86e8P5AwgkRko37XPg/OgN4yMwDSPpWBGnNH5QS8MdwLeyWf4hH72m546dcBdBYKcST0rH8rTSv/3KnvQib8kA57i+6JrkG51OHbcZcL38RA32k2ETXxXCRFA7pPugyxRSjesKnzbp00UANkGf3mmqtDxyDBrFKokLjInIBXfNpJex8iI6mkOdHbvRKqthkxZYLeARiSctUL/pM7rKLM6VKQyh4Pi4iPQGfxm3VZalRNv0z2zk76ughSgToeiUEEGUFvBIJfQfQVwcNOxWauHRof/FtR0kolygwqb5OghVREqV0l8fs0TBqoMfiGiZyaBMoi66AgXpx5d4eujfODUnmZT7jXi/Imzdv+vIzg2Bz3m/MBhL2svvPX/wo1v5xr45f9PiASTHAizxW9RxRgWaAT7zi9FyH0a5pnG3T6BNilnLKfj6fBh2ccdDOzazP4goDIlITJbQbs72aWRujJm0/G57eAE5Niqh3Sq0Nb3y7jbWBv2j2vgFuQqSy9naJQ4we/GZLK/BKzH2FoTNInPiUa0R178bg/tP+fyW1nkIFDfAVT6P8n6JbEAah/ynKBUqRvQ28dtCAcEaVfn3axGmBmQ2xqxoKdvGuf24fZUoEc3ZPn+9+NLFQ3iArMjdtAAAP73fAFSGaGjdfhOSXImqD0ecOEV+urIQ5QJQDgIHiNSkdBAnGDc9prTTatTWk9XW8EXmOfY/rX9IiUoiRxMzLMEh/mdoa/q/+DhtZWjarwAA/F5BbGdqhbMlFcFKPz2sbF//GahT9KZmYH+o7XxM21EKGHjDCuxGgjnI7Rn2UxsQ8H+ZmTbRI8XhdDq0XJLMWKupiPB/ONMH2I/48GffcdQL4fwMeH3eIiZoszgyp2NP2zfewt/5X81IjEqIpa49sv32xdCape2zp298c7Byv7cyNA9cY+f21yIR7XXlg/0KawIbGkhjw9KtoGGFj7T9w6+TtoDkBD66z+dh5L3DuuaLu4riZcUqZoKV+x629iNbO9pnzAhrizbzTspigxXg9vlsLvhPoFs3xuLbz+LKo9mh14xJ7PHwHKgBOBi6zU0RuBI91wOQM5DF+gWh1dQ4nwGGnOFB/kTRo4o0CXYdKo4T4OTJWFRxdIWtPH/QPy3ngZfPcNstK9/0XDac3i1pqFtyT5reBNGNBQzV+2KU3/obGsET2TOE3KuiWVD/H7MmEkAajK0bKV8pl9fcQ1A0fPz6+vWg2/QABgm6akWB6JXQnGunuJl/GCDYR0dk9guRu4D11nP4lulYL7PGvKqR7ISOc7JnmyY6uKrrZPsYqRR7HPlRUq8AQvNzfTE8hHxSWtj/bTU3Yl2MqksaVJLL3AieGTltEn8Su1DJ+z6uAizJU7csom0nS96S+TmyV02Jh7plupZrRZRgPXfU3D+AOqEJfyEX3tbRhYNJbH2ADgIHEK9kXLbJqo0HOpzoQqD6GM/A7wvaHya2F5kk3SLwqwLi4avwpIMbwXxgSPXWEJi4RaglzRostBJiGGhi8zxTQ1NkZ+07FmkNdimAhvDnet3aDusHSbY/e3PZAAu2BjJ7Tu/iLrObx2+gWrN3ZFoJUfGr791CG0lzG4B3NWdhmfbFJOF7TdQd01YcmCftjrSoCV/9WRpW0UDFu5WKqt3Q0lXnynYPfqLYVPkcTS7xBJfKrxHqSjA5QjDqFWXej2LVvU6wxYMXGGyQEWH2yc58wRnMEfSxWtjTCnJldXCvAKovVilI0MfOYRY83NZt2RljiJwmXyAMkcfmlL0cwsvb8lOKnpWR8CGYc8JJ7wRfmUhTwlJ3Pv5BubaxLi1QUJQywwCSEmp/5KZ6PVh/shl3u0ApCVZIuso9M/NQ2Om2ZfrjaZTF4V8wdJbvqlY5czE5gtQMqr+j9Q96INzjX2hU0tapeOI9V81bbTuqvuQUFbOozTLi1pXncR5soEYIYkC2gnINceqZeOaAgG9GBW58Znuffef9vvtpawh8X/QnvszUUJJ9s4QECAIDXb4eqioUlCUct7imTmjla0ZaHeXVAaDJymBcCHDatIi0QD3G09ZAh75KNLZ5OSLVkOZg9A2CcZwGvnVZjLp+8IK2OGUDpTZ55rOdnE+0ceav8hmAMuCorBKsN+soyNxaSuxIhruqdh/NfCqZsEbAwjw7+A55Y7zLabefgqFU53oHSY5Q1w5D8gYVvlKJhYw9U/Z7vnlTuQw+zJrGk1575m0jfsEVFuNA85wIXpLh2RJFIIgkElsmgBUJ8bywBa/SWrxSkTTBpXQrNysCa2RH7a1cKXappHpjq5oEBqB9p55yVobcTAnW/7GvvWayLqDD2cF1HQMQTnvfw0bWRWVaxEuUD1NDfhg3iqeGEeTUZwTk+zgcmuBBgmEeZZRQa1Q21VA1EKElC43MYCFSJwlfqoDK9KpMpC7AZ0dztVIwVGWFL39f7Q1jWk2/TA/heEqax3oPPDF2YNaTapmJTwV7y2d2c+c96PU+rs16oMtnBICECQtqqsJILl+D5EAa6q1TAlIx4mAmNGrs9sAo7PRBH5oXInnqjB3AeEg9xhEgfzil5TIbEGmTQwRKummrG58iCsP0vSg1nEcwZIjbANCoHt9a1ddsYj27klxrgtJDgSU4UnL9XpG/dIFdbhmh7x3SAhwvaisuWVEFm2LM2P8mdscOxIO1F6vUIipWwy0FsVuO7Qy6QpED71BSd8wzh6MuM1pMMTEaxX4cW1XSlHUyrjMtsDW+BA8O6ImDFgOoCEwHmmN+NCOrha2ukaiYK9/8t6xmjCavLRs17tjBzU9aA/55oY0euAr7c55L8tM4DXCDe49C81G5Vhasrd4ulZXsddb2JBEC07GDycPT19z2jo/ZuxCaRntgB+2ZfPbvkH3lk3ICCoUiI7z/j+/tWh/eRdJxWvOGKDfW+qiyzfrEOYW1yHO1wimZ11pVsocyVX2eUmLSSBDl9Oxo0BSqW3QJ2U9z+CVQqA/MEGRlnbjgTeyR8R+1W3uSIxhTIF6bQvcu39+6Dtn5t9pDObG7lD6JhHO4TzPu/gM/nlBpMPSYxaaWC1Uz17EptQdSMvlDhZlFtWzKec1Myumh1BgnWrYlVNpeZXCPi0tbtLNnB0LeFcFTZd2Du3G0uzsSjmQNb3dnyWwRatNlpMn29FUmgr6vRDg8k2y4q2zgeiwi88yd5xcPbqQFt1+ANm5CtOwKfV6dK6oYxPVcXcy8mQlMHxJoI7fvCjkbr1tLnZMCqY2GaImlWe1pSroEmBgodzPZkCIHX8vNYWoSNpJk2AEnyGhIjHsSqkNMuuFoga4SCD2HteZ0NRPUeNaHd7RIdkhmYOBNZi0guPXjJHVCPB/+naD69OuKCA1GIdne6UfchJqhjPJFznfVeIZrtoWhMDFX8hf3NF6/VXwVdMl9wo6Zy7w46SfHPtTPuhWgicisv5N+OB4ikfqTzbGKAyOabRiqKi4sWvPDEJBTBam9ktSDUKcjU/WVIyC3+xLAKeB7SjO4d5vJeebpac381XxdhsuP4N9biA2brbPg5t2hcn54cPw9yJW9K7CjEyYFUzhjrYIXTNFSNkV0K8GhvpTh5naqMlJTKLMcOBGNUk3vra5azEnYSwvwbKAp2CdrIDzHf3LSJJbqtWrKr/veJZJgT16OXuvScRTOC9NY+dbApgGjfTJW6pgLdz5GpuWea9jceAygEztl0PIk/zUMKK9v3ts50xvDYl1djv9i6CIj3pPicNERtsKx+k+xfW+qyMTu0AigwmyXZtAPgXQg8FgGMGqJ9bLM7QtnLaxfs7ZVUALHi4UW4D42/ofaPUZyKaUM5FhicNsOPKqh3KJsTYKid5CXVxB2I1InGB/45UszTMk+WvpBCI4R/6cM6xNL2ZGE03Mc5fUFHtovClAqHYsGPr8zUDN8hZm5Z+lym9A1REICHYynzr+l0Wi4dJDxECapkzBrg8ArvbMSZcmYDipmw2+SFaBcwS0WFyWy7g/5ZB2BTMcXNAT4eg9s615LI/LuZ5U11CdBUVI0Mv8y+4T5eJGmgVcENRzv4JiQbvDT7vncm8ZAohf7Qknw2Oq7Ief0Z31eiHlgtnDW+PA01D8Tr9AHtlhKa8yb2G5qaFvwMnqJcgxAzKJSd+KfTYAGUK7j3CwBNbrZNYnGqNW19ZyQ6qXRl+5gmhhKYrkwdMwglVTXqunMsU2jHsM+gQhEIy+QPNFnnR6+heg9WWJXPHyVEMQ6BwbCQ4B8QA85IN39pT9vVWX2uP3D2zRqYuZWD5I3T1jb4gSzlmOq9rclT8YdE5aibnbcgED5bvsZPnhE6RMr48N1YraWXCJR1XHB5N8y0B36k80NqZke8GTmgrYLSB4a0yeuLI0UIs/W6Obgz+krRPr9FOpspAL5pPxuybPOc3i6BdXgOktC16n1VDHAFccQdFXIKiTAiB398WEQK6tKbdMOlW0OgpjwItrLW/8ACjbvgo9WmQ8tMTp909bi2ri/xfuYze+PVjI8sog3HXNIP6zAqEdFmiXJ8crVb0SPSypMr85+8WlVlHK+kY0PhfimLcA5Xfwqsl8/9lqKqcNDH8WC0djhA/mmaanPoeo8lnnB6FKu9nyAE0IB+8q56j8YJtkA4dS1w42ADu22rH38Cozf0vyD8uV6o5tUMS7i8DCDgEiDak6BUKJ50U+Ae+F7E9KoZNojbtcURE4YQc0I9WvqZUvVGNNJTTUGAAG9qhU0gJ6AGQTazTi/MBmAwa5NicCjc1+EpBrGJm7RpkvJq3dxfGoqR7YjHKQp2PGQf9rrM97ePnwlcgsTGT0z464vKAppBYJEK0KzOrYjBFJktmFAAAA', 1739394269000.0, 1740074933000.0, NULL),
(2, 'Cozy apartment (Example)', '{"name":"Kuz","id":"license:e7875d5761664d494a6b11f74d54d76dc105c9d7"}', '{"x":-5000.0,"y":-4000.0,"z":900.0}', '{"timecycle":"MP_lowgarage"}', '{"level":0,"tiles":{"1":{"2":{"1":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_r":{"@c":0,"@tx":1,"@br":true},"@w_l":{"@tp":"quart_wall","@c":0,"@tx":1,"@br":false},"@w_b":{"@c":0,"@tx":1,"@br":true}},"@tl":{"@tx":0,"@c":0}},"3":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@c":0,"@tx":1,"@br":true},"@w_t":{"@c":0,"@tx":1,"@br":true}}},"2":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_l":{"@tp":"quart_wall","@c":0,"@tx":1,"@br":false},"@w_r":{"@ex":{"@wd":{"@tx":0,"@c":0}},"@br":true,"@c":0,"@tx":1,"@tp":"@wwd"}},"@tl":{"@tx":0,"@c":0}}},"1":{"3":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim_d":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@ex":{"@df":{"@tx":0,"@c":3}},"@br":false,"@c":0,"@tx":1,"@tp":"@dw"},"@w_t":{"@c":0,"@tx":1,"@br":true}}},"2":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_r":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@tp":"@w","@c":0,"@tx":1,"@br":false},"@w_r":{"@tp":"quart_wall","@c":0,"@tx":1,"@br":false}}},"1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}},"@w_t":{"lamp_1":{"@c":44}},"@w_l":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@tp":"@w","@c":0,"@tx":1,"@br":false},"@w_r":{"@tp":"quart_wall","@c":0,"@tx":1,"@br":false}}},"0":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim_d":{"@c":3}},"@w_r":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@ex":{"@df":{"@tx":0,"@c":3}},"@br":false,"@c":0,"@tx":1,"@tp":"@dw"},"@w_r":{"@c":0,"@tx":1,"@br":true}}},"-1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}},"@w_l":{"wall_trim":{"@c":3}},"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@c":0,"@tx":1,"@br":true},"@w_l":{"@tp":"@w","@c":0,"@tx":1,"@br":false},"@w_b":{"@c":0,"@tx":1,"@br":true}}}},"-2":{"3":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@c":31,"@tx":"7","@br":true},"@w_t":{"@c":55,"@tx":"1","@br":true}}},"2":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@ex":{"@wd":{"@tx":1,"@c":0}},"@br":true,"@c":31,"@tx":"7","@tp":"@wwd"}}},"1":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@c":31,"@tx":"7","@br":true},"@w_b":{"@tp":"@w","@c":55,"@tx":"1","@br":false}}},"0":{"@tl":{"@tx":"5","@c":56},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@c":47,"@tx":"1","@br":true},"@w_t":{"@tp":"@w","@c":47,"@tx":"1","@br":false}}},"-1":{"@tl":{"@tx":"5","@c":56},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@tp":"@w","@c":47,"@tx":"1","@br":true},"@w_b":{"@c":47,"@tx":"1","@br":true}}}},"0":{"3":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim_d":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@ex":{"@d":{"@tx":5,"@c":0}},"@br":false,"@c":55,"@tx":"1","@tp":"@dw"},"@w_t":{"@c":55,"@tx":"1","@br":true}}},"2":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@tp":"@w","@c":55,"@tx":"1","@br":false}}},"1":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}},"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@tp":"@w","@c":55,"@tx":"1","@br":false},"@w_b":{"@tp":"@w","@c":55,"@tx":"1","@br":false}}},"0":{"@tl":{"@tx":"5","@c":56},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim_d":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@ex":{"@d":{"@tx":5,"@c":0}},"@br":false,"@c":47,"@tx":"1","@tp":"@dw"},"@w_t":{"@tp":"@w","@c":47,"@tx":"1","@br":false}}},"-1":{"@tl":{"@tx":"5","@c":56},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}},"@w_b":{"wall_trim":{"@c":3},"painting_6":{"@c":55}}},"@ws":{"@w_r":{"@tp":"@w","@c":47,"@tx":"1","@br":false},"@w_b":{"@c":47,"@tx":"1","@br":true}}}},"-1":{"3":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_t":{"@ex":{"@wd":{"@tx":1,"@c":0}},"@br":true,"@c":55,"@tx":"1","@tp":"@wwd"}}},"2":{"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"lamp_1":{"@c":44}}},"@tl":{"@tx":5,"@c":1}},"1":{"@tl":{"@tx":5,"@c":1},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_b":{"@tp":"@w","@c":55,"@tx":"1","@br":false}}},"0":{"@tl":{"@tx":"5","@c":56},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_t":{"wall_trim":{"@c":3}},"@w_b":{"lamp_1":{"@c":44}}},"@ws":{"@w_t":{"@tp":"@w","@c":47,"@tx":"1","@br":false}}},"-1":{"@tl":{"@tx":"5","@c":56},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_b":{"@ex":{"@wd":{"@tx":0,"@c":0}},"@br":true,"@c":47,"@tx":"1","@tp":"@wwd"}}}}},"0":{"1":{"-1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim_d":{"@c":3}},"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@ex":{"@d":{"@tx":3,"@c":0},"@df":{"@tx":0,"@c":3}},"@br":true,"@c":0,"@tx":"1","@tp":"@dw"},"@w_b":{"@tp":"@w","@c":0,"@tx":"1","@br":false}}},"1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@tp":"@w","@c":0,"@tx":"1","@br":false},"@w_t":{"@tp":"@w","@c":0,"@tx":"1","@br":false}}},"3":{"@tl":{"@tx":9,"@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"shower":{"@c":55}}},"@ws":{"@w_r":{"@c":55,"@tx":"6","@br":true},"@w_t":{"@c":55,"@tx":"6","@br":true},"@w_b":{"@tp":"@w","@c":55,"@tx":"6","@br":false}}},"2":{"@tl":{"@tx":9,"@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"lamp_1":{"@c":12}},"@w_r":{"spill_5":{"@c":55},"toilet_1":{"@c":55},"wart_7":{"@c":55}},"@w_t":{"tp_roll":{"@c":55}},"@w_b":{"wvent_H":{"@c":55}}},"@ws":{"@w_r":{"@tp":"@w","@c":55,"@tx":"6","@br":false},"@w_t":{"@tp":"@w","@c":55,"@tx":"6","@br":false},"@w_b":{"@tp":"@w","@c":55,"@tx":"6","@br":false}}},"-3":{"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"spill_1":{"@c":55},"lamp_6":{"@c":2}}},"@tl":{"@tx":"10","@c":2}},"0":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_r":{"@tp":"archway","@c":0,"@tx":"1","@br":false}},"@tl":{"@tx":1,"@c":0}},"-2":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_t":{"@tp":"@w","@c":1,"@tx":"2","@br":false}},"@tl":{"@tx":"11","@c":2}},"-4":{"@tl":{"@tx":"11","@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"banner_4":{"@c":55}}},"@ws":{"@w_b":{"@c":1,"@tx":"2","@br":true}}}},"2":{"1":{"@st":{"side":"@w_t","@c":12,"@tx":"2"},"@cl":{"@tx":"0","@c":0},"@ws":{"@w_l":{"@tp":"@w","@c":0,"@tx":1,"@br":false},"@w_r":{"@c":0,"@tx":1,"@br":true}},"@tl":{"@tx":1,"@c":0}},"2":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_r":{"@c":0,"@tx":1,"@br":true},"@w_t":{"@c":0,"@tx":1,"@br":true},"@w_l":{"@tp":"@w","@c":0,"@tx":1,"@br":false}},"@tl":{"@tx":1,"@c":0}},"-3":{"@tl":{"@tx":"10","@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"garage_door_4":{"@c":2}}},"@ws":{"@w_r":{"@c":1,"@tx":"2","@br":true}}},"0":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"socket":{"@c":43},"wall_trim":{"@c":3}},"@w_b":{"wall_trim":{"@c":3},"fusebox":{"@c":43}}},"@ws":{"@w_r":{"@tp":"@w","@c":0,"@tx":1,"@br":true},"@w_l":{"@tp":"archway","@c":0,"@tx":1,"@br":false},"@w_b":{"@c":0,"@tx":1,"@br":true}}},"-2":{"@tl":{"@tx":"11","@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_t":{"wvent":{"@c":55}}},"@ws":{"@w_r":{"@c":1,"@tx":"2","@br":true},"@w_t":{"@c":1,"@tx":"2","@br":true}}},"-4":{"@tl":{"@tx":"11","@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"control_panel":{"@c":55}}},"@ws":{"@w_r":{"@c":1,"@tx":"2","@br":true},"@w_b":{"@c":1,"@tx":"2","@br":true}}}},"-3":{"3":{"@tl":{"@tx":"14","@c":46},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@ex":{"@wd":{"@tx":2,"@c":0}},"@br":true,"@c":0,"@tx":"1","@tp":"@wwd"},"@w_t":{"@c":24,"@tx":"10","@br":true}}},"2":{"@tl":{"@tx":"14","@c":46},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_b":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@c":0,"@tx":"1","@br":true},"@w_b":{"@tp":"@w","@c":0,"@tx":"1","@br":false}}},"1":{"@tl":{"@tx":"16","@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"kitch_sink_1":{"@c":55}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_l":{"@c":47,"@tx":"9","@br":true},"@w_t":{"@tp":"@w","@c":0,"@tx":"1","@br":false}}},"0":{"@tl":{"@tx":"16","@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wspill_3":{"@c":55},"kitch_cook_1":{"@c":55}},"@w_r":{"lamp_1":{"@c":12}}},"@ws":{"@w_l":{"@c":47,"@tx":"9","@br":true}}},"-1":{"@tl":{"@tx":"16","@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"kitch_corner_1":{"@c":55}}},"@ws":{"@w_l":{"@c":47,"@tx":"9","@br":true},"@w_b":{"@c":47,"@tx":"9","@br":true}}}},"0":{"-1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"socket":{"@c":43},"wart_3":{"@c":55},"wall_trim":{"@c":3}}},"@ws":{"@w_b":{"@tp":"@w","@c":0,"@tx":"1","@br":false}}},"1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_t":{"wall_trim_d":{"@c":3}}},"@ws":{"@w_t":{"@ex":{"@d":{"@tx":5,"@c":0},"@df":{"@tx":0,"@c":3}},"@br":false,"@c":0,"@tx":"1","@tp":"@dw"}}},"3":{"@tl":{"@tx":9,"@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_t":{"coat_hook":{"@c":55}},"@w_b":{"lamp_1":{"@c":12}}},"@ws":{"@w_l":{"@tp":"@w","@c":55,"@tx":"6","@br":false},"@w_t":{"@c":55,"@tx":"6","@br":true}}},"2":{"@tl":{"@tx":9,"@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"sink_2":{"@c":55}}},"@ws":{"@w_l":{"@tp":"@w","@c":55,"@tx":"6","@br":false},"@w_b":{"@tp":"@dw","@c":55,"@tx":"6","@br":false}}},"-3":{"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"lamp_6":{"@c":2}}},"@tl":{"@tx":"10","@c":2}},"0":{"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"lamp_1":{"@c":52}}},"@tl":{"@tx":1,"@c":0}},"-2":{"@tl":{"@tx":"11","@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"socket":{"@c":43}},"@w_t":{"shelf_3":{"@c":2}}},"@ws":{"@w_t":{"@tp":"@w","@c":1,"@tx":"2","@br":false}}},"-4":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_b":{"@c":1,"@tx":"2","@br":true}},"@tl":{"@tx":"11","@c":2}}},"-2":{"3":{"@tl":{"@tx":"14","@c":46},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_t":{"socket":{"@c":43},"wall_trim":{"@c":3}}},"@ws":{"@w_t":{"@c":24,"@tx":"10","@br":true}}},"2":{"@tl":{"@tx":"14","@c":46},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"wall_trim":{"@c":3},"dimmer":{"@c":43}}},"@ws":{"@w_b":{"@tp":"@w","@c":0,"@tx":"1","@br":false}}},"1":{"@tl":{"@tx":"16","@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"kitch_1":{"@c":0}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@tp":"@hw","@c":0,"@tx":"1","@br":false},"@w_t":{"@tp":"@w","@c":0,"@tx":"1","@br":false}}},"0":{"@tl":{"@tx":"16","@c":0},"@cl":{"@tx":"0","@c":0}},"-1":{"@tl":{"@tx":"16","@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"kitch_fridge_1":{"@c":55}}},"@ws":{"@w_b":{"@c":47,"@tx":"9","@br":true}}}},"-1":{"-1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_b":{"wall_trim_d":{"@c":3}}},"@ws":{"@w_b":{"@ex":{"@d":{"@tx":5,"@c":0},"@df":{"@tx":0,"@c":3}},"@br":false,"@c":0,"@tx":"1","@tp":"@dw"}}},"1":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"wall_trim":{"@c":3}},"@w_t":{"wall_trim_d":{"@c":3}}},"@ws":{"@w_l":{"@tp":"@hw","@c":0,"@tx":"1","@br":false},"@w_t":{"@ex":{"@df":{"@tx":0,"@c":3}},"@br":false,"@c":0,"@tx":"1","@tp":"@dw"}}},"3":{"@tl":{"@tx":"14","@c":46},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3},"wart_4":{"@c":55}},"@w_t":{"wall_trim":{"@c":3}}},"@ws":{"@w_r":{"@tp":"@w","@c":0,"@tx":"1","@br":false},"@w_t":{"@c":24,"@tx":"10","@br":true}}},"2":{"@tl":{"@tx":"14","@c":46},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_r":{"wall_trim":{"@c":3}},"@w_b":{"wall_trim_d":{"@c":3}}},"@ws":{"@w_r":{"@tp":"@w","@c":0,"@tx":"1","@br":false},"@w_b":{"@ex":{"@d":{"@tx":5,"@c":0}},"@br":false,"@c":0,"@tx":"1","@tp":"@dw"}}},"-3":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_l":{"@c":1,"@tx":"2","@br":true}},"@tl":{"@tx":"10","@c":2}},"0":{"@tl":{"@tx":1,"@c":0},"@cl":{"@tx":"0","@c":0}},"-2":{"@cl":{"@tx":"0","@c":0},"@ws":{"@w_l":{"@c":1,"@tx":"2","@br":true},"@w_t":{"@tp":"@dw","@c":1,"@tx":"2","@br":false}},"@tl":{"@tx":"11","@c":2}},"-4":{"@tl":{"@tx":"11","@c":2},"@cl":{"@tx":"0","@c":0},"@dc":{"@w_l":{"workbench_1":{"@c":2}}},"@ws":{"@w_l":{"@c":1,"@tx":"2","@br":true},"@w_b":{"@c":1,"@tx":"2","@br":true}}}}}},"spawnPoint":{"x":1.0,"y":-1.0,"z":0.0,"w":90.0}}', '{"entities":[[-1635725541,0,"-6,-2,0","0,0,90",1],[-1635725541,0,"-6,0,0","0,0,90",1],[-1635725541,0,"-6,2,0","0,0,90",1],[2030240800,46,"-6,4,0.01","0,0,90",1],[2030240800,46,"-6,6,0.01","0,0,90",1],[-1635725541,0,"-4,-2,0","0,0,90",1],[-1635725541,0,"-4,0,0","0,0,90",1],[-1635725541,0,"-4,2,0","0,0,90",1],[2030240800,46,"-4,4,0.01","0,0,90",1],[2030240800,46,"-4,6,0.01","0,0,90",1],[1698684062,2,"-2,-8,0","0,0,90",1],[1333637402,2,"-2,-6,0","0,0,90",1],[1698684062,2,"-2,-4,0","0,0,90",1],[-1505128557,0,"-2,-2,0","0,0,90",1],[-1505128557,0,"-2,0,0","0,0,90",1],[-1505128557,0,"-2,2,0","0,0,90",1],[2030240800,46,"-2,4,0.01","0,0,90",1],[2030240800,46,"-2,6,0.01","0,0,90",1],[1698684062,2,"0,-8,0","0,0,90",1],[1333637402,2,"0,-6,0","0,0,90",1],[1698684062,2,"0,-4,0","0,0,90",1],[-1505128557,0,"0,-2,0","0,0,90",1],[-1505128557,0,0,"0,0,90",1],[-1505128557,0,"0,2,0","0,0,90",1],[1104221633,2,"0,4,0","0,0,90",1],[1104221633,2,"0,6,0","0,0,90",1],[1698684062,2,"2,-8,0","0,0,90",1],[1333637402,2,"2,-6,0","0,0,90",1],[1698684062,2,"2,-4,0","0,0,90",1],[-1505128557,0,"2,-2,0","0,0,90",1],[-1505128557,0,"2,0,0","0,0,90",1],[-1505128557,0,"2,2,0","0,0,90",1],[1104221633,2,"2,4,0","0,0,90",1],[1104221633,2,"2,6,0","0,0,90",1],[1698684062,2,"4,-8,0","0,0,90",1],[1333637402,2,"4,-6,0","0,0,90",1],[1698684062,2,"4,-4,0","0,0,90",1],[-1505128557,0,"4,0,0","0,0,90",1],[-1505128557,0,"4,2,0","0,0,90",1],[-1505128557,0,"4,4,0","0,0,90",1],[-536902914,56,"-4,-2,3.06","0,0,90",1],[-536902914,56,"-4,0,3.06","0,0,90",1],[-536902914,1,"-4,2,3.06","0,0,90",1],[-536902914,1,"-4,4,3.06","0,0,90",1],[-536902914,1,"-4,6,3.06","0,0,90",1],[-536902914,56,"-2,-2,3.06","0,0,90",1],[-536902914,56,"-2,0,3.06","0,0,90",1],[-536902914,1,"-2,2,3.06","0,0,90",1],[-536902914,1,"-2,4,3.06","0,0,90",1],[-536902914,1,"-2,6,3.06","0,0,90",1],[-536902914,56,"0,-2,3.06","0,0,90",1],[-536902914,56,"0,0,3.06","0,0,90",1],[-536902914,1,"0,2,3.06","0,0,90",1],[-536902914,1,"0,4,3.06","0,0,90",1],[-536902914,1,"0,6,3.06","0,0,90",1],[-1505128557,0,"2,-2,3.05","0,0,90",1],[-1505128557,0,"2,0,3.05","0,0,90",1],[-1505128557,0,"2,2,3.05","0,0,90",1],[-1505128557,0,"2,4,3.05","0,0,90",1],[-1505128557,0,"2,6,3.05","0,0,90",1],[-1505128557,0,"4,6,3.05","0,0,90",1],[1206387719,0,"-6,-2,0",0,1],[-1870191664,55,"-6,-2,0","0,0,90",1],[1249287318,47,"-6,-2,0","0,0,90",1],[1249287318,47,"-6,-2,0",0,1],[-1635725541,0,"-6,-2,0","0,0,90",1],[1206387719,0,"-6,0,0",0,1],[-1730283893,12,"-6,0,0","0,0,-90",1],[1852005748,55,"-6,0,0",0,1],[-709927976,55,"-6.93,0,1.1","90,0,90",1],[1249287318,47,"-6,0,0",0,1],[-1635725541,0,"-6,0,0","0,0,90",1],[1206387719,0,"-6,2,0",0,1],[1780128341,3,"-6,2,0","0,0,-90",1],[1480071296,55,"-6,2,0",0,1],[-1474858684,0,"-6,2,0","0,0,-90",1],[1249287318,47,"-6,2,0",0,1],[-1635725541,0,"-6,2,0","0,0,90",1],[1206387719,0,"-6,4,0",0,1],[1780128341,3,"-6,4,0","0,0,90",1],[1780128341,3,"-6,4,0",0,1],[-1474858684,0,"-6,4,0","0,0,90",1],[-1474858684,0,"-6,4,0",0,1],[2030240800,46,"-6,4,0.01","0,0,90",1],[1206387719,0,"-6,6,0",0,1],[1780128341,3,"-6,6,0","0,0,-90",1],[1780128341,3,"-6,6,0",0,1],[2164716,24,"-6,6,0","0,0,-90",1],[965480654,0,"-6,6,0",0,1],[783900769,0,"-6.001,6,0",0,1],[2030240800,46,"-6,6,0.01","0,0,90",1],[1206387719,0,"-4,-2,0",0,1],[-1475401166,55,"-4,-2,0","0,0,90",1],[1249287318,47,"-4,-2,0","0,0,90",1],[-1635725541,0,"-4,-2,0","0,0,90",1],[1206387719,0,"-4,0,0",0,1],[-1635725541,0,"-4,0,0","0,0,90",1],[1206387719,0,"-4,2,0",0,1],[1770323810,0,"-4,2,0","0,0,180",1],[1780128341,3,"-4,2,0","0,0,-90",1],[1942631867,0,"-4,2,0","0,0,-180",1],[-1474858684,0,"-4,2,0","0,0,-90",1],[-1635725541,0,"-4,2,0","0,0,90",1],[1206387719,0,"-4,4,0",0,1],[1780128341,3,"-4,4,0","0,0,90",1],[-92963831,43,"-4,3.07,1.4","0,0,-180",1],[-1474858684,0,"-4,4,0","0,0,90",1],[2030240800,46,"-4,4,0.01","0,0,90",1],[1206387719,0,"-4,6,0",0,1],[1780128341,3,"-4,6,0","0,0,-90",1],[2164716,24,"-4,6,0","0,0,-90",1],[2030240800,46,"-4,6,0.01","0,0,90",1],[1206387719,0,"-2,-8,0",0,1],[1593539404,2,"-2.5,-8,0","0,0,90",1],[-1120035952,1,"-2,-8,0","0,0,90",1],[-1120035952,1,"-2,-8,0",0,1],[1698684062,2,"-2,-8,0","0,0,90",1],[1206387719,0,"-2,-6,0",0,1],[-1120035952,1,"-2,-6,0",0,1],[1333637402,2,"-2,-6,0","0,0,90",1],[1206387719,0,"-2,-4,0",0,1],[-494408289,1,"-2,-4,0","0,0,-90",1],[-1120035952,1,"-2,-4,0",0,1],[1698684062,2,"-2,-4,0","0,0,90",1],[1206387719,0,"-2,-2,0",0,1],[1583887730,3,"-2,-2,0","0,0,90",1],[1859061291,0,"-2,-2,0","0,0,90",1],[-88942360,0,"-2.65,-3,1.156","0,0,-180",false],[-457560855,3,"-2,-2,-0.01","0,0,90",1],[-1505128557,0,"-2,-2,0","0,0,90",1],[1206387719,0,"-2,0,0",0,1],[-1505128557,0,"-2,0,0","0,0,90",1],[1206387719,0,"-2,2,0",0,1],[1583887730,3,"-2,2,0","0,0,-90",1],[1780128341,3,"-2,2,0",0,1],[1859061291,0,"-2,2,0","0,0,-90",1],[-457560855,3,"-2,2,-0.01","0,0,-90",1],[1942631867,0,"-2,2,0",0,1],[-1505128557,0,"-2,2,0","0,0,90",1],[1206387719,0,"-2,4,0",0,1],[1583887730,3,"-2,4,0","0,0,90",1],[1780128341,3,"-2,4,0","0,0,180",1],[1859061291,0,"-2,4,0","0,0,90",1],[-88942360,0,"-2.65,3,1.156","0,0,-180",false],[-1474858684,0,"-2,4,0","0,0,-180",1],[2030240800,46,"-2,4,0.01","0,0,90",1],[1206387719,0,"-2,6,0",0,1],[1780128341,3,"-2,6,0","0,0,180",1],[-2034124065,55,"-1.08,6,1.7","0,0,-90",1],[1780128341,3,"-2,6,0","0,0,-90",1],[-1474858684,0,"-2,6,0","0,0,-180",1],[2164716,24,"-2,6,0","0,0,-90",1],[2030240800,46,"-2,6,0.01","0,0,90",1],[1206387719,0,"0,-8,0",0,1],[-1120035952,1,"0,-8,0","0,0,90",1],[1698684062,2,"0,-8,0","0,0,90",1],[1206387719,0,"0,-6,0",0,1],[1004518528,2,"0,-6,-0.02","0,0,90",1],[1333637402,2,"0,-6,0","0,0,90",1],[1206387719,0,"0,-4,0",0,1],[1158946078,2,"0,-3.31,1",0,1],[-1120035952,1,"0,-4,0","0,0,-90",1],[1698684062,2,"0,-4,0","0,0,90",1],[1206387719,0,"0,-2,0",0,1],[1780128341,3,"0,-2,0","0,0,90",1],[1016735948,55,"0,-2.92,1.7","0,0,-180",1],[-1474858684,0,"0,-2,0","0,0,90",1],[-1505128557,0,"0,-2,0","0,0,90",1],[1206387719,0,0,0,1],[-1730283893,52,0,"0,0,-90",1],[-1505128557,0,0,"0,0,90",1],[1206387719,0,"0,2,0",0,1],[1583887730,3,"0,2,0","0,0,-90",1],[1859061291,0,"0,2,0","0,0,-90",1],[-88942360,0,"0.65,3,1.156",0,false],[-457560855,3,"0,2,-0.01","0,0,-90",1],[-1505128557,0,"0,2,0","0,0,90",1],[1206387719,0,"0,4,0",0,1],[1926087217,55,"-0.73,4,0.9","0,0,90",1],[640251105,55,"0,4,0","0,0,90",1],[-511515622,55,"0,4,0",0,1],[1104221633,2,"0,4,0","0,0,90",1],[1206387719,0,"0,6,0",0,1],[-1730283893,12,"0,6,0","0,0,-180",1],[1535443769,55,"0,6.87,1.4",0,1],[-511515622,55,"0,6,0","0,0,-90",1],[-511515622,55,"0,6,0",0,1],[1104221633,2,"0,6,0","0,0,90",1],[1206387719,0,"2,-8,0",0,1],[109839468,55,"2,-8,-0.5","0,0,90",1],[-1120035952,1,"2,-8,0","0,0,90",1],[1698684062,2,"2,-8,0","0,0,90",1],[1206387719,0,"2,-6,0",0,1],[1004518528,2,"2,-6,-0.02","0,0,90",1],[-98687819,55,"2.38,-5.79,0.01","0,0,70",1],[1333637402,2,"2,-6,0","0,0,90",1],[1206387719,0,"2,-4,0",0,1],[-1120035952,1,"2,-4,0","0,0,-90",1],[1698684062,2,"2,-4,0","0,0,90",1],[1206387719,0,"2,-2,0",0,1],[1780128341,3,"2,-2,0","0,0,90",1],[1583887730,3,"2,-2,0","0,0,180",1],[-1474858684,0,"2,-2,0","0,0,90",1],[1859061291,0,"2,-2,0","0,0,-180",1],[1639387890,0,"3,-2.65,1.156","0,0,-90",1],[-457560855,3,"2,-2,-0.01","0,0,-180",1],[-1505128557,0,"2,-2,0","0,0,90",1],[1206387719,0,"2,0,0",0,1],[789184549,0,"2,0,0","0,0,-180",1],[-1505128557,0,"2,0,0","0,0,90",1],[1206387719,0,"2,2,0",0,1],[1780128341,3,"2,2,0","0,0,180",1],[1780128341,3,"2,2,0","0,0,-90",1],[-1474858684,0,"2,2,0","0,0,-180",1],[-1474858684,0,"2,2,0","0,0,-90",1],[-1505128557,0,"2,2,0","0,0,90",1],[1206387719,0,"2,4,0",0,1],[1161501201,55,"2,3.07,2.64","0,0,-180",1],[-688857505,55,"2.33,4.31,0.01","0,0,-117",1],[-587414879,55,"2.92,4,2","0,0,-90",1],[-930879665,55,"2.62,4,0","0,0,-90",1],[149803107,55,"2,4.93,0.9",0,1],[-1730283893,12,"2,4,0","0,0,90",1],[-511515622,55,"2,4,0","0,0,90",1],[-511515622,55,"2,4,0","0,0,-180",1],[-511515622,55,"2,4,0","0,0,-90",1],[1104221633,2,"2,4,0","0,0,90",1],[1206387719,0,"2,6,0",0,1],[-1302427646,55,"2,6,0","0,0,-180",1],[-511515622,55,"2,6,0","0,0,90",1],[-511515622,55,"2,6,0","0,0,-180",1],[-511515622,55,"2,6,0","0,0,-90",1],[1104221633,2,"2,6,0","0,0,90",1],[1206387719,0,"4,-8,0",0,1],[-1832931250,55,"4,-8.93,1.4","0,0,-180",1],[-1120035952,1,"4,-8,0","0,0,90",1],[-1120035952,1,"4,-8,0","0,0,-180",1],[1698684062,2,"4,-8,0","0,0,90",1],[1206387719,0,"4,-6,0",0,1],[783120868,2,"4.92,-6,1.18","0,0,-90",1],[-1120035952,1,"4,-6,0","0,0,-180",1],[1333637402,2,"4,-6,0","0,0,90",1],[1206387719,0,"4,-4,0",0,1],[1161501201,55,"4,-3.07,0.33",0,1],[-1120035952,1,"4,-4,0","0,0,-180",1],[-1120035952,1,"4,-4,0","0,0,-90",1],[1698684062,2,"4,-4,0","0,0,90",1],[1206387719,0,"4,0,0",0,1],[1780128341,3,"4,0,0","0,0,90",1],[1621391584,43,"4,-0.87,1.65","0,0,-180",1],[1780128341,3,"4,0,0","0,0,180",1],[-1474858684,0,"4,0,0","0,0,90",1],[-1474858684,0,"4,0,0","0,0,-180",1],[789184549,0,"4,0,0",0,1],[-1505128557,0,"4,0,0","0,0,90",1],[-1474858684,0,"4,2,0","0,0,-180",1],[-1474858684,0,"4,2,0",0,1],[960873695,12,"4,2,0",0,1],[-1505128557,0,"4,2,0","0,0,90",1],[-1474858684,0,"4,4,0","0,0,-180",1],[-1474858684,0,"4,4,0","0,0,-90",1],[-1474858684,0,"4,4,0",0,1],[-1505128557,0,"4,4,0","0,0,90",1],[1206387719,0,"-4,-2,3.05",0,1],[1780128341,3,"-4,-2,3.05","0,0,90",1],[1780128341,3,"-4,-2,3.05",0,1],[-1474858684,47,"-4,-2,3.05","0,0,90",1],[-1474858684,47,"-4,-2,3.05",0,1],[-536902914,56,"-4,-2,3.06","0,0,90",1],[1206387719,0,"-4,0,3.05",0,1],[1780128341,3,"-4,0,3.05","0,0,-90",1],[1780128341,3,"-4,0,3.05",0,1],[-1474858684,47,"-4,0,3.05","0,0,-90",1],[-1474858684,47,"-4,0,3.05",0,1],[-536902914,56,"-4,0,3.06","0,0,90",1],[1206387719,0,"-4,2,3.05",0,1],[1780128341,3,"-4,2,3.05","0,0,90",1],[1780128341,3,"-4,2,3.05",0,1],[-1474858684,55,"-4,2,3.05","0,0,90",1],[-1889091597,31,"-4,2,3.05",0,1],[-536902914,1,"-4,2,3.06","0,0,90",1],[1206387719,0,"-4,4,3.05",0,1],[1780128341,3,"-4,4,3.05",0,1],[-394629460,31,"-4,4,3.05",0,1],[9667606,0,"-4.001,4,3.05",0,1],[-536902914,1,"-4,4,3.06","0,0,90",1],[1206387719,0,"-4,6,3.05",0,1],[1780128341,3,"-4,6,3.05","0,0,-90",1],[1780128341,3,"-4,6,3.05",0,1],[-1474858684,55,"-4,6,3.05","0,0,-90",1],[-1889091597,31,"-4,6,3.05",0,1],[-536902914,1,"-4,6,3.06","0,0,90",1],[1206387719,0,"-2,-2,3.05",0,1],[1780128341,3,"-2,-2,3.05","0,0,90",1],[965480654,47,"-2,-2,3.05","0,0,90",1],[1580023624,0,"-2,-2.001,3.05","0,0,90",1],[-536902914,56,"-2,-2,3.06","0,0,90",1],[1206387719,0,"-2,0,3.05",0,1],[-1730283893,44,"-2,0,3.05","0,0,-180",1],[1780128341,3,"-2,0,3.05","0,0,-90",1],[-1474858684,47,"-2,0,3.05","0,0,-90",1],[-536902914,56,"-2,0,3.06","0,0,90",1],[1206387719,0,"-2,2,3.05",0,1],[1780128341,3,"-2,2,3.05","0,0,90",1],[-1474858684,55,"-2,2,3.05","0,0,90",1],[-536902914,1,"-2,2,3.06","0,0,90",1],[1206387719,0,"-2,4,3.05",0,1],[-1730283893,44,"-2,4,3.05","0,0,-180",1],[-536902914,1,"-2,4,3.06","0,0,90",1],[1206387719,0,"-2,6,3.05",0,1],[1780128341,3,"-2,6,3.05","0,0,-90",1],[965480654,55,"-2,6,3.05","0,0,-90",1],[9667606,0,"-2,6.001,3.05","0,0,-90",1],[-536902914,1,"-2,6,3.06","0,0,90",1],[1206387719,0,"0,-2,3.05",0,1],[1780128341,3,"0,-2,3.05","0,0,90",1],[158478566,55,"0,-2.92,4.25","0,0,-180",1],[1780128341,3,"0,-2,3.05","0,0,180",1],[-1474858684,47,"0,-2,3.05","0,0,90",1],[-1474858684,47,"0,-2,3.05","0,0,-180",1],[-536902914,56,"0,-2,3.06","0,0,90",1],[1206387719,0,"0,0,3.05",0,1],[1583887730,3,"0,0,3.05","0,0,180",1],[1780128341,3,"0,0,3.05","0,0,-90",1],[1859061291,47,"0,0,3.05","0,0,-180",1],[-88942360,0,"1,-0.65,4.206","0,0,-90",false],[-1474858684,47,"0,0,3.05","0,0,-90",1],[-536902914,56,"0,0,3.06","0,0,90",1],[1206387719,0,"0,2,3.05",0,1],[1780128341,3,"0,2,3.05","0,0,90",1],[1780128341,3,"0,2,3.05","0,0,180",1],[-1474858684,55,"0,2,3.05","0,0,90",1],[-1474858684,55,"0,2,3.05","0,0,-180",1],[-536902914,1,"0,2,3.06","0,0,90",1],[1206387719,0,"0,4,3.05",0,1],[1780128341,3,"0,4,3.05","0,0,180",1],[-1474858684,55,"0,4,3.05","0,0,-180",1],[-536902914,1,"0,4,3.06","0,0,90",1],[1206387719,0,"0,6,3.05",0,1],[1583887730,3,"0,6,3.05","0,0,180",1],[1780128341,3,"0,6,3.05","0,0,-90",1],[1859061291,55,"0,6,3.05","0,0,-180",1],[-88942360,0,"1,5.35,4.206","0,0,-90",false],[-1474858684,55,"0,6,3.05","0,0,-90",1],[-536902914,1,"0,6,3.06","0,0,90",1],[1206387719,0,"2,-2,3.05",0,1],[1780128341,3,"2,-2,3.05","0,0,90",1],[1780128341,3,"2,-2,3.05","0,0,180",1],[1780128341,3,"2,-2,3.05",0,1],[-1474858684,0,"2,-2,3.05","0,0,90",1],[-1474858684,0,"2,-2,3.05","0,0,-180",1],[-1474858684,0,"2,-2,3.05",0,1],[-1505128557,0,"2,-2,3.05","0,0,90",1],[1206387719,0,"2,0,3.05",0,1],[1780128341,3,"2,0,3.05","0,0,180",1],[1583887730,3,"2,0,3.05",0,1],[-1474858684,0,"2,0,3.05","0,0,-180",1],[1859061291,0,"2,0,3.05",0,1],[-457560855,3,"2,0,3.04",0,1],[-1505128557,0,"2,0,3.05","0,0,90",1],[1206387719,0,"2,2,3.05",0,1],[1780128341,3,"2,2,3.05","0,0,180",1],[-1730283893,44,"2,2,3.05",0,1],[1780128341,3,"2,2,3.05",0,1],[1484824362,0,"2,2,3.05","0,0,-180",1],[-1474858684,0,"2,2,3.05",0,1],[-1505128557,0,"2,2,3.05","0,0,90",1],[1206387719,0,"2,4,3.05",0,1],[1780128341,3,"2,4,3.05","0,0,180",1],[1780128341,3,"2,4,3.05",0,1],[1484824362,0,"2,4,3.05","0,0,-180",1],[-1474858684,0,"2,4,3.05",0,1],[-1505128557,0,"2,4,3.05","0,0,90",1],[1206387719,0,"2,6,3.05",0,1],[1780128341,3,"2,6,3.05","0,0,-90",1],[1583887730,3,"2,6,3.05",0,1],[-1474858684,0,"2,6,3.05","0,0,-90",1],[1859061291,0,"2,6,3.05",0,1],[-457560855,3,"2,6,3.04",0,1],[-1505128557,0,"2,6,3.05","0,0,90",1],[1206387719,0,"4,2,3.05",0,1],[-1474858684,0,"4,2,3.05","0,0,90",1],[-1474858684,0,"4,2,3.05","0,0,-180",1],[1484824362,0,"4,2,3.05",0,1],[1206387719,0,"4,4,3.05",0,1],[965480654,0,"4,4,3.05","0,0,-180",1],[1580023624,0,"4.001,4,3.05","0,0,-180",1],[1484824362,0,"4,4,3.05",0,1],[1206387719,0,"4,6,3.05",0,1],[1780128341,3,"4,6,3.05","0,0,180",1],[1780128341,3,"4,6,3.05","0,0,-90",1],[-1474858684,0,"4,6,3.05","0,0,-180",1],[-1474858684,0,"4,6,3.05","0,0,-90",1],[-1505128557,0,"4,6,3.05","0,0,90",1]]}', 'data:image/webp;base64,UklGRkQJAABXRUJQVlA4WAoAAAAgAAAA3wEADQEASUNDUBgCAAAAAAIYAAAAAAQwAABtbnRyUkdCIFhZWiAAAAAAAAAAAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQAA9tYAAQAAAADTLQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNjAAAA8AAAAHRyWFlaAAABZAAAABRnWFlaAAABeAAAABRiWFlaAAABjAAAABRyVFJDAAABoAAAAChnVFJDAAABoAAAAChiVFJDAAABoAAAACh3dHB0AAAByAAAABRjcHJ0AAAB3AAAADxtbHVjAAAAAAAAAAEAAAAMZW5VUwAAAFgAAAAcAHMAUgBHAEIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAFhZWiAAAAAAAABvogAAOPUAAAOQWFlaIAAAAAAAAGKZAAC3hQAAGNpYWVogAAAAAAAAJKAAAA+EAAC2z3BhcmEAAAAAAAQAAAACZmYAAPKnAAANWQAAE9AAAApbAAAAAAAAAABYWVogAAAAAAAA9tYAAQAAAADTLW1sdWMAAAAAAAAAAQAAAAxlblVTAAAAIAAAABwARwBvAG8AZwBsAGUAIABJAG4AYwAuACAAMgAwADEANlZQOCAGBwAAkEMAnQEq4AEOAT6dTqRMpawjoqRSKGGAE4lpbuFxIcY/1y/2eOVYY6AyePsd2hv8dvqXJ/ONmrfuWkDhtTx3euLZVNJ3kOlzbw26re8h0ubeG3Vb3kOlzbw26re8h0ubeG3Vb3kOlzbw26re8h0ubeG3Vb3kOlzbw26re8hQoJz/F9coFTSd5Dpc28Nuq3uph9sQ8P5AY9pNQFD9kguZthb22GE96wzo6O3CHCwYS5awsJpawTSd5CbngdenJhXnVxSFnielzAWoqD9Z+6+zxKEOOgD3ORpjEOlywRl0TWRlJESqf3QqRWBAjspXh9LmwtDuijW3G9Es1p8Dm3htwGVlFAbI7jSTZPAiw4FHHugAuiMJeqeECo0yjIEt5eStkVoPyJVfDg55EhLfQona9epl5HDVtWri0efn4zRL83KidPPxpwJpU9ZYTFk8QfIwT+1FxT//yxNd7YTNKrbhsNUH0ubbuQ+IA+A7eULAEM7IcrnEosMiQp8OXixYwIefbRjPuCqZ9ajYFuuBvlqYQ7yeo6vIh3YHzbw26rfWmxowk5N4Ah7N4nbRlyqEfnRxmfy4fCWNF9unvIdLnWDGWdJox0G3vkRArR6Wl1pZzKsIfG473MGu6/RjZbxsQD5t4bdXz5pc38jdbASrEDam71UyOMAJniJCaTvIdLtaVGYpzJcgjyJCaTvIdLm3huCIiQmk7yHS5t4bdVvVIkuN1W95Do4AAP7+pJ1BowAAAAAltuwj+JeMSkNeVDj0wWpFThM7fesAVnH8YUZl8Us36ZxEEW9ubUgqAGaHL4JUmFwcwzFQT9UQx7vJ2JCOd30cWyjtk0ympDJsPbKuQG0IH6lZwW45KZBZ+Mj4ZphBE4mZGev5zwK17ytg4CVwQtT/opCrzHM38XC2tvE60/OVlBTn5xV6y1wRZcPFqFnldW5+oo8yK9IP5cgHv6ViLKmsMkQgSaBLbzgmt+DfYeu3BsXfTiqbG5zqYhgO9urLWT3IW+ho9SZgLcsoUDaEOKbOyMhlFqDBTPEP8uiZcttJpr5UhAs/uM71a+npfjHtpJ7HU58GCNGX2lSMTbam4ppdz5LRZVPqqmd/Oq5TyEW8syUclp/TRS3coEo7SN4EAdiAntCFuWUflMu1DMuEVY9keHwAnJ4j2G6n4xykQUZNAc2zjY/38za6ZZiJ++IOVLO8s//7Fy/t5q/XDp+Rs6OE2AoA+G7IgqGLfEy/i5I1sNmHwX+8LB1UPcnZUaPeQ2FAm7F35/iFiBYkQUDD90e9nTitH2tgndwf0XUTmlTDTd0idVmcAdRpk+Qvs53AMC3rvbBncJaPU05xJCaWp3W/Va6QBy5vwbdSRhEg2CHpdnVUR9ULJassEoV+Qm+IQty2VJno6soHLRKZuvi0/VbuweFYwOn/aQwzzH467NLU3v6IVYdbKvnMHv4nbOZsrNBPXKPsMxtzrI2QUsh034UK75LtNBkLv7BQB9rEgPePIfuKzrEeJ6g9OuYxUgetO7DM3H5rhhR3HlXTpGEKTIU0ABh/S78cHPIr84qIrCpEaMD1tLsJH3jN+q2UikabWwtawXbCCTxEDrXtoSyU3TnwRRS2QsAnKIlZYSeCAdjgAw/630uYeCZ3AGSWBAafaJv5gMJLnbexSLEQ0gH3Zlbg4Qkx0jkM1XHVzy1KoBA1OdXwuYeadb6tNvvFQlYfG0Rf+IW488/I6JohaXEi453pOsV55eGLEZjc448blAt8s2GqAIJR3nO78dO4hkEM2n0h2c/Onb+NkpQQkXKJPh7YQwZ4P/X8xlLmioKYZ3I44IsdrXmhzLwx4TcsPJxsHKhtzdByTH1MvCld9a5cLlV+YVIPrnt748j9kC1+tEnARNSTknAZ7VO4zv05E9LI4/bWqCb4CLKpJnrJrcP6i0UcTnagSjWntNKgmlr34wCSEqS0BjmCKzxwAB65dCKNYU2x8mh8TH+DSJEtFTdZrPPeb8S6O2931SEmPFXE21c4HViMZ7SHFObvdnyFZdbR3c30m2kFNhfqJW0q6iWdeezZiIQ8GPBj4Bd56iGY4dDJA9F+UhWYJqqpqhh5V9NAVj5ZtM0+4eafG7ZT/b7mMtw05LV+uA9Hx6uY1IQy7lv8iyiEal/0/TFHzA0hU3UXhJnsuf1tOwUuc7Qk/VLzFb6lfERe5g92T4ELq8XFBgjxOHMey52IsPQymyxPG/ZD4/FdtmuVjRlTNjFrqMBW6zrZVgEv+fYHEVv2yahGe7+wJuyNhBlBqsExSvdfI3SHbO55sO0oTdUxXHXCnJdhE4Fi56aBKcse2mm8AGDnrYO7fbubNIC0TejBKEldu5kgwUQl1b3Y/4A5uYt68NctUuOB7BQ3na62H7ZnODaogLcAHwEgAAAAAA==', 1737923548000.0, 1740075426000.0, NULL);

-- Structure for `l2s_hotels`
DROP TABLE IF EXISTS `l2s_hotels`;
CREATE TABLE `l2s_hotels` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `hotel` text DEFAULT NULL,
  `name` text DEFAULT NULL,
  `citizenid` varchar(50) DEFAULT NULL,
  `price` int(11) NOT NULL DEFAULT 0,
  `room` int(11) DEFAULT NULL,
  `expire` datetime DEFAULT current_timestamp(),
  `cardnumber` text DEFAULT NULL,
  `stashType` int(11) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4;

-- Structure for `lapraces`
DROP TABLE IF EXISTS `lapraces`;
CREATE TABLE `lapraces` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `checkpoints` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `records` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creator` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distance` int(11) DEFAULT NULL,
  `raceid` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `raceid` (`raceid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `management_outfits`
DROP TABLE IF EXISTS `management_outfits`;
CREATE TABLE `management_outfits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `minrank` int(11) NOT NULL DEFAULT 0,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Cool Outfit',
  `gender` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'male',
  `model` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `props` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `components` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `mapeditor_audit`
DROP TABLE IF EXISTS `mapeditor_audit`;
CREATE TABLE `mapeditor_audit` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `license` varchar(100) NOT NULL,
  `player_name` varchar(100) NOT NULL,
  `action` varchar(50) NOT NULL,
  `object_id` int(10) unsigned DEFAULT NULL,
  `detail` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_object` (`object_id`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

-- Data for `mapeditor_audit`
INSERT INTO `mapeditor_audit` (`id`, `license`, `player_name`, `action`, `object_id`, `detail`, `created_at`) VALUES
(1, 'license:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ChillyCrab8454', 'create', 1, '{"rotation":{"z":-0.0,"y":-0.0,"x":0.0},"name":"Carrier Light","id":1,"coords":{"z":4.2349100112915,"y":-1543.1981201171876,"x":-894.3375854492188},"propName":"hei_prop_carrier_light_01"}', 1781821114000.0),
(2, 'license:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ChillyCrab8454', 'world_delete', NULL, '{"coords":{"z":0.10396990925073,"y":-1581.888916015625,"x":-911.2928466796875},"prop_spawn":"prop_dock_bouy_2"}', 1781821150000.0);

-- Structure for `mapeditor_categories`
DROP TABLE IF EXISTS `mapeditor_categories`;
CREATE TABLE `mapeditor_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT 'New Category',
  `parent_id` int(10) unsigned DEFAULT NULL,
  `slot_limit` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_parent` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `mapeditor_deleted_objects`
DROP TABLE IF EXISTS `mapeditor_deleted_objects`;
CREATE TABLE `mapeditor_deleted_objects` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `prop_hash` varchar(255) NOT NULL,
  `coords` longtext NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `mapeditor_deleted_objects`
INSERT INTO `mapeditor_deleted_objects` (`id`, `prop_hash`, `coords`, `created_at`) VALUES
(1, 'prop_dock_bouy_2', '{"z":0.10396990925073,"y":-1581.888916015625,"x":-911.2928466796875}', 1781821150000.0);

-- Structure for `mapeditor_exports`
DROP TABLE IF EXISTS `mapeditor_exports`;
CREATE TABLE `mapeditor_exports` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `mapeditor_object_categories`
DROP TABLE IF EXISTS `mapeditor_object_categories`;
CREATE TABLE `mapeditor_object_categories` (
  `object_id` int(10) unsigned NOT NULL,
  `category_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`object_id`),
  KEY `idx_category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `mapeditor_objects`
DROP TABLE IF EXISTS `mapeditor_objects`;
CREATE TABLE `mapeditor_objects` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `prop_hash` varchar(255) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `coords` longtext NOT NULL,
  `rotation` longtext NOT NULL,
  `properties` longtext DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_deleted` (`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `mapeditor_objects`
INSERT INTO `mapeditor_objects` (`id`, `prop_hash`, `label`, `coords`, `rotation`, `properties`, `deleted`, `created_at`) VALUES
(1, 'hei_prop_carrier_light_01', 'Carrier Light', '{"z":4.2349100112915,"y":-1543.1981201171876,"x":-894.3375854492188}', '{"z":-0.0,"y":-0.0,"x":0.0}', '{"surface":0,"f":1,"lod":350,"c":1,"alpha255":255,"db":1,"a":1,"g":1}', 0, 1781821114000.0);

-- Structure for `npwd_calls`
DROP TABLE IF EXISTS `npwd_calls`;
CREATE TABLE `npwd_calls` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(48) CHARACTER SET utf8mb4 DEFAULT NULL,
  `transmitter` varchar(255) NOT NULL,
  `receiver` varchar(255) NOT NULL,
  `is_accepted` tinyint(4) DEFAULT 0,
  `isAnonymous` tinyint(4) NOT NULL DEFAULT 0,
  `start` varchar(255) DEFAULT NULL,
  `end` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `identifier` (`identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_darkchat_channel_members`
DROP TABLE IF EXISTS `npwd_darkchat_channel_members`;
CREATE TABLE `npwd_darkchat_channel_members` (
  `channel_id` int(11) NOT NULL,
  `user_identifier` varchar(255) NOT NULL,
  `is_owner` tinyint(4) NOT NULL DEFAULT 0,
  KEY `npwd_darkchat_channel_members_npwd_darkchat_channels_id_fk` (`channel_id`) USING BTREE,
  CONSTRAINT `npwd_darkchat_channel_members_npwd_darkchat_channels_id_fk` FOREIGN KEY (`channel_id`) REFERENCES `npwd_darkchat_channels` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `npwd_darkchat_channels`
DROP TABLE IF EXISTS `npwd_darkchat_channels`;
CREATE TABLE `npwd_darkchat_channels` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `channel_identifier` varchar(191) NOT NULL,
  `label` varchar(255) DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `darkchat_channels_channel_identifier_uindex` (`channel_identifier`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4;

-- Structure for `npwd_darkchat_messages`
DROP TABLE IF EXISTS `npwd_darkchat_messages`;
CREATE TABLE `npwd_darkchat_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `channel_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `user_identifier` varchar(255) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_image` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `darkchat_messages_darkchat_channels_id_fk` (`channel_id`) USING BTREE,
  CONSTRAINT `darkchat_messages_darkchat_channels_id_fk` FOREIGN KEY (`channel_id`) REFERENCES `npwd_darkchat_channels` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4;

-- Structure for `npwd_marketplace_listings`
DROP TABLE IF EXISTS `npwd_marketplace_listings`;
CREATE TABLE `npwd_marketplace_listings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(48) CHARACTER SET utf8mb4 DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `number` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `description` varchar(255) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `reported` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `identifier` (`identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_match_profiles`
DROP TABLE IF EXISTS `npwd_match_profiles`;
CREATE TABLE `npwd_match_profiles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(48) CHARACTER SET utf8mb4 NOT NULL,
  `name` varchar(90) NOT NULL,
  `image` varchar(255) NOT NULL,
  `bio` varchar(512) DEFAULT NULL,
  `location` varchar(45) DEFAULT NULL,
  `job` varchar(45) DEFAULT NULL,
  `tags` varchar(255) NOT NULL DEFAULT '',
  `voiceMessage` varchar(512) DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `identifier_UNIQUE` (`identifier`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Data for `npwd_match_profiles`
INSERT INTO `npwd_match_profiles` (`id`, `identifier`, `name`, `image`, `bio`, `location`, `job`, `tags`, `voiceMessage`, `createdAt`, `updatedAt`) VALUES
(1, 'ETK100KY', 'Pierre Mkz', 'https://upload.wikimedia.org/wikipedia/commons/a/ac/No_image_available.svg', '', '', '', '', NULL, 1774062239000.0, 1774062239000.0);

-- Structure for `npwd_match_views`
DROP TABLE IF EXISTS `npwd_match_views`;
CREATE TABLE `npwd_match_views` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(48) CHARACTER SET utf8mb4 NOT NULL,
  `profile` int(11) NOT NULL,
  `liked` tinyint(4) DEFAULT 0,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `match_profile_idx` (`profile`),
  KEY `identifier` (`identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_messages`
DROP TABLE IF EXISTS `npwd_messages`;
CREATE TABLE `npwd_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `message` varchar(512) CHARACTER SET utf8mb4 NOT NULL,
  `user_identifier` varchar(48) CHARACTER SET utf8mb4 NOT NULL,
  `conversation_id` varchar(512) NOT NULL,
  `isRead` tinyint(4) NOT NULL DEFAULT 0,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `visible` tinyint(4) NOT NULL DEFAULT 1,
  `author` varchar(255) NOT NULL,
  `is_embed` tinyint(4) NOT NULL DEFAULT 0,
  `embed` varchar(512) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `user_identifier` (`user_identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_messages_conversations`
DROP TABLE IF EXISTS `npwd_messages_conversations`;
CREATE TABLE `npwd_messages_conversations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `conversation_list` varchar(225) CHARACTER SET utf8mb4 NOT NULL,
  `label` varchar(60) CHARACTER SET utf8mb4 DEFAULT '',
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_message_id` int(11) DEFAULT NULL,
  `is_group_chat` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_messages_participants`
DROP TABLE IF EXISTS `npwd_messages_participants`;
CREATE TABLE `npwd_messages_participants` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `conversation_id` int(11) NOT NULL,
  `participant` varchar(225) CHARACTER SET utf8mb4 NOT NULL,
  `unread_count` int(11) DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `message_participants_npwd_messages_conversations_id_fk` (`conversation_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_notes`
DROP TABLE IF EXISTS `npwd_notes`;
CREATE TABLE `npwd_notes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(48) CHARACTER SET utf8mb4 NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `identifier` (`identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_phone_contacts`
DROP TABLE IF EXISTS `npwd_phone_contacts`;
CREATE TABLE `npwd_phone_contacts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(48) CHARACTER SET utf8mb4 DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `number` varchar(20) DEFAULT NULL,
  `display` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `identifier` (`identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_phone_gallery`
DROP TABLE IF EXISTS `npwd_phone_gallery`;
CREATE TABLE `npwd_phone_gallery` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(48) CHARACTER SET utf8mb4 DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `identifier` (`identifier`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_twitter_likes`
DROP TABLE IF EXISTS `npwd_twitter_likes`;
CREATE TABLE `npwd_twitter_likes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `profile_id` int(11) NOT NULL,
  `tweet_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_combination` (`profile_id`,`tweet_id`),
  KEY `profile_idx` (`profile_id`),
  KEY `tweet_idx` (`tweet_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_twitter_profiles`
DROP TABLE IF EXISTS `npwd_twitter_profiles`;
CREATE TABLE `npwd_twitter_profiles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `profile_name` varchar(90) NOT NULL,
  `identifier` varchar(48) CHARACTER SET utf8mb4 NOT NULL,
  `avatar_url` varchar(255) DEFAULT 'https://i.fivemanage.com/images/3ClWwmpwkFhL.png',
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `profile_name_UNIQUE` (`profile_name`),
  KEY `identifier` (`identifier`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Data for `npwd_twitter_profiles`
INSERT INTO `npwd_twitter_profiles` (`id`, `profile_name`, `identifier`, `avatar_url`, `createdAt`, `updatedAt`) VALUES
(1, 'Pierre_Mkz', 'ETK100KY', 'https://i.fivemanage.com/images/3ClWwmpwkFhL.png', 1774062239000.0, 1774062239000.0);

-- Structure for `npwd_twitter_reports`
DROP TABLE IF EXISTS `npwd_twitter_reports`;
CREATE TABLE `npwd_twitter_reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `profile_id` int(11) NOT NULL,
  `tweet_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_combination` (`profile_id`,`tweet_id`),
  KEY `profile_idx` (`profile_id`),
  KEY `tweet_idx` (`tweet_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `npwd_twitter_tweets`
DROP TABLE IF EXISTS `npwd_twitter_tweets`;
CREATE TABLE `npwd_twitter_tweets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `message` varchar(1000) CHARACTER SET utf8mb4 NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `likes` int(11) NOT NULL DEFAULT 0,
  `identifier` varchar(48) CHARACTER SET utf8mb4 NOT NULL,
  `visible` tinyint(4) NOT NULL DEFAULT 1,
  `images` varchar(1000) CHARACTER SET utf8mb4 DEFAULT '',
  `retweet` int(11) DEFAULT NULL,
  `profile_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `npwd_twitter_tweets_npwd_twitter_profiles_id_fk` (`profile_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `nxtgn_crafting_bench_location_crafts`
DROP TABLE IF EXISTS `nxtgn_crafting_bench_location_crafts`;
CREATE TABLE `nxtgn_crafting_bench_location_crafts` (
  `location` varchar(36) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `recipe` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `started_at` int(11) DEFAULT NULL,
  `completed_at` int(11) DEFAULT 0,
  `paused_at` int(11) DEFAULT NULL,
  `craft_id` varchar(50) NOT NULL,
  `removed_items` longtext DEFAULT NULL,
  `result_items` longtext DEFAULT NULL,
  UNIQUE KEY `craft_id` (`craft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Structure for `nxtgn_crafting_bench_locations`
DROP TABLE IF EXISTS `nxtgn_crafting_bench_locations`;
CREATE TABLE `nxtgn_crafting_bench_locations` (
  `uuid` varchar(36) NOT NULL,
  `bench_type` varchar(36) NOT NULL,
  `loc_x` float NOT NULL DEFAULT 0,
  `loc_y` float NOT NULL DEFAULT 0,
  `loc_z` float NOT NULL DEFAULT 0,
  `loc_h` float NOT NULL DEFAULT 0,
  `is_portable` int(11) NOT NULL DEFAULT 0,
  `shared_levels` int(1) DEFAULT NULL,
  `shared_queue` int(1) DEFAULT NULL,
  `routing_bucket` int(11) DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`uuid`),
  KEY `FK_nxtgn_crafting_bench_locations_nxtgn_crafting_bench_types` (`bench_type`) USING BTREE,
  CONSTRAINT `FK_nxtgn_crafting_bench_locations_nxtgn_crafting_bench_types` FOREIGN KEY (`bench_type`) REFERENCES `nxtgn_crafting_bench_types` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_bench_locations`
INSERT INTO `nxtgn_crafting_bench_locations` (`uuid`, `bench_type`, `loc_x`, `loc_y`, `loc_z`, `loc_h`, `is_portable`, `shared_levels`, `shared_queue`, `routing_bucket`, `created_by`, `created_at`) VALUES
('44224088-6980-40c5-8da8-7d24b8355599', 'b0000001-0000-0000-0000-000000000002', -917.24, -1220.53, 4.01, -49.58, 0, NULL, NULL, NULL, 'ETK100KY', 1781645531000.0),
('8d257565-a6b2-421e-8e4b-35684c569421', 'b0000001-0000-0000-0000-000000000001', -911.02, -1216.99, 4.1, 0, 1, NULL, NULL, NULL, 'ETK100KY', 1781649512000.0),
('9fd9ae24-74e8-4501-8cf6-564a71041c16', '49ad30f6-ab16-43be-a871-dbccf129b99c', -922.61, -1223.53, 4.14, 0, 0, NULL, NULL, NULL, 'ETK100KY', 1781648570000.0),
('bc49f08e-3cf3-42ce-a518-d5eb43379366', '49ad30f6-ab16-43be-a871-dbccf129b99c', -913.01, -1219.34, 4.08, 0, 1, NULL, NULL, NULL, 'ETK100KY', 1781649639000.0);

-- Structure for `nxtgn_crafting_bench_type_access`
DROP TABLE IF EXISTS `nxtgn_crafting_bench_type_access`;
CREATE TABLE `nxtgn_crafting_bench_type_access` (
  `bench_type` varchar(50) NOT NULL,
  `access` varchar(50) NOT NULL,
  `ranks` longtext DEFAULT NULL,
  UNIQUE KEY `bench_type` (`bench_type`,`access`),
  CONSTRAINT `FK__nxtgn_crafting_bench_types` FOREIGN KEY (`bench_type`) REFERENCES `nxtgn_crafting_bench_types` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_bench_type_access`
INSERT INTO `nxtgn_crafting_bench_type_access` (`bench_type`, `access`, `ranks`) VALUES
('b0000001-0000-0000-0000-000000000001', 'admin', NULL),
('b0000001-0000-0000-0000-000000000002', 'job-police', NULL),
('b0000001-0000-0000-0000-000000000003', 'job-ambulance', NULL);

-- Structure for `nxtgn_crafting_bench_type_categories`
DROP TABLE IF EXISTS `nxtgn_crafting_bench_type_categories`;
CREATE TABLE `nxtgn_crafting_bench_type_categories` (
  `uuid` varchar(36) NOT NULL,
  `bench_type` varchar(36) NOT NULL,
  `category` varchar(36) NOT NULL,
  `is_default_denied` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`uuid`),
  UNIQUE KEY `bench_type` (`bench_type`,`category`),
  KEY `FK_bench_type_categories_categories` (`category`),
  CONSTRAINT `FK_bench_type_categories_bench_types` FOREIGN KEY (`bench_type`) REFERENCES `nxtgn_crafting_bench_types` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `FK_bench_type_categories_categories` FOREIGN KEY (`category`) REFERENCES `nxtgn_crafting_categories` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_bench_type_categories`
INSERT INTO `nxtgn_crafting_bench_type_categories` (`uuid`, `bench_type`, `category`, `is_default_denied`) VALUES
('85a322e2-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000002', 'c0000001-0000-0000-0000-000000000002', 0),
('85a324ee-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000002', 'c0000001-0000-0000-0000-000000000003', 0),
('85a3256c-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000002', 'c0000001-0000-0000-0000-000000000001', 1),
('85a325af-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000002', 'c0000001-0000-0000-0000-000000000004', 0),
('85a325f5-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000003', 'c0000001-0000-0000-0000-000000000003', 0),
('85a3263c-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000003', 'c0000001-0000-0000-0000-000000000004', 0),
('85a32685-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000004', 'c0000001-0000-0000-0000-000000000004', 0),
('85a326cf-69c3-11f1-9aed-b082e24b867f', 'b0000001-0000-0000-0000-000000000004', 'c0000001-0000-0000-0000-000000000001', 0);

-- Structure for `nxtgn_crafting_bench_type_category_recipes`
DROP TABLE IF EXISTS `nxtgn_crafting_bench_type_category_recipes`;
CREATE TABLE `nxtgn_crafting_bench_type_category_recipes` (
  `bench_type_category` varchar(36) NOT NULL,
  `recipe` varchar(36) NOT NULL,
  UNIQUE KEY `bench_type_category` (`bench_type_category`,`recipe`),
  KEY `FK_bench_type_category_recipes_recipes` (`recipe`),
  KEY `FK_bench_type_category_recipes_bench_types` (`bench_type_category`) USING BTREE,
  CONSTRAINT `FK_bench_type_category_recipes_bench_type_categories` FOREIGN KEY (`bench_type_category`) REFERENCES `nxtgn_crafting_bench_type_categories` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `FK_bench_type_category_recipes_recipes` FOREIGN KEY (`recipe`) REFERENCES `nxtgn_crafting_recipes` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Structure for `nxtgn_crafting_bench_type_levels`
DROP TABLE IF EXISTS `nxtgn_crafting_bench_type_levels`;
CREATE TABLE `nxtgn_crafting_bench_type_levels` (
  `bench_type` varchar(36) NOT NULL,
  `category` varchar(36) DEFAULT NULL,
  `level` float NOT NULL DEFAULT 1,
  UNIQUE KEY `bench_type_category` (`bench_type`,`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Structure for `nxtgn_crafting_bench_types`
DROP TABLE IF EXISTS `nxtgn_crafting_bench_types`;
CREATE TABLE `nxtgn_crafting_bench_types` (
  `uuid` varchar(36) NOT NULL,
  `name` varchar(50) NOT NULL,
  `model` varchar(50) DEFAULT NULL,
  `full_access` int(1) NOT NULL DEFAULT 0,
  `shared_levels` int(1) NOT NULL DEFAULT 0,
  `shared_queue` int(1) NOT NULL DEFAULT 0,
  `shared_queue_claim` varchar(10) NOT NULL DEFAULT 'anyone',
  `shared_queue_cancel` varchar(10) NOT NULL DEFAULT 'anyone',
  `created_by` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_bench_types`
INSERT INTO `nxtgn_crafting_bench_types` (`uuid`, `name`, `model`, `full_access`, `shared_levels`, `shared_queue`, `shared_queue_claim`, `shared_queue_cancel`, `created_by`, `created_at`) VALUES
('49ad30f6-ab16-43be-a871-dbccf129b99c', 'Free Bancada', 'default', 1, 1, 0, 'anyone', 'anyone', 'ETK100KY', 1781646545000.0),
('b0000001-0000-0000-0000-000000000001', 'Admin', 'default', 1, 0, 0, 'anyone', 'anyone', 'resource', 1781642390000.0),
('b0000001-0000-0000-0000-000000000002', 'Police', 'default', 0, 0, 0, 'anyone', 'anyone', 'resource', 1781642390000.0),
('b0000001-0000-0000-0000-000000000003', 'Ambulance', 'med_bench', 0, 0, 0, 'anyone', 'anyone', 'resource', 1781642390000.0),
('b0000001-0000-0000-0000-000000000004', 'Criminal', 'workbench', 0, 0, 0, 'anyone', 'anyone', 'resource', 1781642390000.0);

-- Structure for `nxtgn_crafting_blueprints`
DROP TABLE IF EXISTS `nxtgn_crafting_blueprints`;
CREATE TABLE `nxtgn_crafting_blueprints` (
  `uuid` varchar(36) NOT NULL,
  `label` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `uses` int(11) DEFAULT NULL,
  `item` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_blueprints`
INSERT INTO `nxtgn_crafting_blueprints` (`uuid`, `label`, `description`, `uses`, `item`) VALUES
('bl000001-0000-0000-0000-000000000001', 'Pistol', 'Learn how to craft pistols.', NULL, NULL),
('bl000001-0000-0000-0000-000000000002', 'Rifle', 'Learn how to craft rifles.', NULL, NULL),
('bl000001-0000-0000-0000-000000000003', 'Ammunition', 'Learn how to craft ammunition.', NULL, NULL);

-- Structure for `nxtgn_crafting_categories`
DROP TABLE IF EXISTS `nxtgn_crafting_categories`;
CREATE TABLE `nxtgn_crafting_categories` (
  `uuid` varchar(36) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` text NOT NULL DEFAULT '',
  `icon` varchar(50) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_categories`
INSERT INTO `nxtgn_crafting_categories` (`uuid`, `title`, `description`, `icon`, `image`) VALUES
('c0000001-0000-0000-0000-000000000001', 'Weapons', 'Craft various weapons and ammunition.', 'security', NULL),
('c0000001-0000-0000-0000-000000000002', 'Police', 'Specialized law enforcement equipment.', 'local_police', NULL),
('c0000001-0000-0000-0000-000000000003', 'Medical', 'Emergency medical supplies and aids.', 'medical_services', NULL),
('c0000001-0000-0000-0000-000000000004', 'Tools', 'Essential tools for various tasks.', 'build', NULL);

-- Structure for `nxtgn_crafting_player_blueprints`
DROP TABLE IF EXISTS `nxtgn_crafting_player_blueprints`;
CREATE TABLE `nxtgn_crafting_player_blueprints` (
  `identifier` varchar(255) NOT NULL,
  `blueprint` varchar(36) NOT NULL,
  UNIQUE KEY `identifier` (`identifier`,`blueprint`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Structure for `nxtgn_crafting_player_history`
DROP TABLE IF EXISTS `nxtgn_crafting_player_history`;
CREATE TABLE `nxtgn_crafting_player_history` (
  `identifier` varchar(255) NOT NULL,
  `bench_type` varchar(36) NOT NULL,
  `bench_location` varchar(36) NOT NULL,
  `recipe` varchar(36) NOT NULL,
  `quantity` int(11) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_player_history`
INSERT INTO `nxtgn_crafting_player_history` (`identifier`, `bench_type`, `bench_location`, `recipe`, `quantity`, `timestamp`) VALUES
('ETK100KY', 'b0000001-0000-0000-0000-000000000002', '44224088-6980-40c5-8da8-7d24b8355599', '13132d77-ab3c-4af4-9435-e7875bbc6ee6', 1, 1781647532000.0),
('ETK100KY', 'b0000001-0000-0000-0000-000000000002', '44224088-6980-40c5-8da8-7d24b8355599', '13132d77-ab3c-4af4-9435-e7875bbc6ee6', 1, 1781647640000.0);

-- Structure for `nxtgn_crafting_player_levels`
DROP TABLE IF EXISTS `nxtgn_crafting_player_levels`;
CREATE TABLE `nxtgn_crafting_player_levels` (
  `identifier` varchar(255) NOT NULL DEFAULT '0',
  `category` varchar(36) NOT NULL,
  `level` float NOT NULL DEFAULT 0,
  UNIQUE KEY `identifier` (`identifier`,`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_player_levels`
INSERT INTO `nxtgn_crafting_player_levels` (`identifier`, `category`, `level`) VALUES
('ETK100KY', 'c0000001-0000-0000-0000-000000000002', 2.08265);

-- Structure for `nxtgn_crafting_players`
DROP TABLE IF EXISTS `nxtgn_crafting_players`;
CREATE TABLE `nxtgn_crafting_players` (
  `identifier` varchar(255) NOT NULL,
  `level` float NOT NULL DEFAULT 1,
  UNIQUE KEY `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_players`
INSERT INTO `nxtgn_crafting_players` (`identifier`, `level`) VALUES
('ETK100KY', 100);

-- Structure for `nxtgn_crafting_recipe_blueprints`
DROP TABLE IF EXISTS `nxtgn_crafting_recipe_blueprints`;
CREATE TABLE `nxtgn_crafting_recipe_blueprints` (
  `recipe_id` varchar(36) NOT NULL,
  `blueprint_id` varchar(36) NOT NULL,
  UNIQUE KEY `recipe_id` (`recipe_id`,`blueprint_id`) USING BTREE,
  KEY `FK_nxtgn_crafting_recipe_blueprints_nxtgn_crafting_blueprints` (`blueprint_id`),
  CONSTRAINT `FK_nxtgn_crafting_recipe_blueprints_nxtgn_crafting_blueprints` FOREIGN KEY (`blueprint_id`) REFERENCES `nxtgn_crafting_blueprints` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `FK_nxtgn_crafting_recipe_blueprints_nxtgn_crafting_recipes` FOREIGN KEY (`recipe_id`) REFERENCES `nxtgn_crafting_recipes` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;

-- Data for `nxtgn_crafting_recipe_blueprints`
INSERT INTO `nxtgn_crafting_recipe_blueprints` (`recipe_id`, `blueprint_id`) VALUES
('13132d77-ab3c-4af4-9435-e7875bbc6ee6', 'bl000001-0000-0000-0000-000000000001'),
('r0000001-0000-0000-0000-000000000002', 'bl000001-0000-0000-0000-000000000003');

-- Structure for `nxtgn_crafting_recipe_ingredients`
DROP TABLE IF EXISTS `nxtgn_crafting_recipe_ingredients`;
CREATE TABLE `nxtgn_crafting_recipe_ingredients` (
  `recipe_id` varchar(36) NOT NULL,
  `item` varchar(50) NOT NULL,
  `count` int(11) NOT NULL DEFAULT 1,
  UNIQUE KEY `recipe_id` (`recipe_id`,`item`),
  CONSTRAINT `FK_nxtgn_crafting_recipe_ingredients_nxtgn_crafting_recipes` FOREIGN KEY (`recipe_id`) REFERENCES `nxtgn_crafting_recipes` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_recipe_ingredients`
INSERT INTO `nxtgn_crafting_recipe_ingredients` (`recipe_id`, `item`, `count`) VALUES
('13132d77-ab3c-4af4-9435-e7875bbc6ee6', 'iron', 3),
('r0000001-0000-0000-0000-000000000001', 'metalscrap', 10),
('r0000001-0000-0000-0000-000000000001', 'plastic', 8),
('r0000001-0000-0000-0000-000000000002', 'copper', 2),
('r0000001-0000-0000-0000-000000000002', 'metalscrap', 5),
('r0000001-0000-0000-0000-000000000003', 'plastic', 2);

-- Structure for `nxtgn_crafting_recipe_results`
DROP TABLE IF EXISTS `nxtgn_crafting_recipe_results`;
CREATE TABLE `nxtgn_crafting_recipe_results` (
  `recipe_id` varchar(36) NOT NULL,
  `item` varchar(50) NOT NULL,
  `count` int(11) NOT NULL DEFAULT 1,
  `metadata` longtext DEFAULT NULL,
  UNIQUE KEY `recipe_id` (`recipe_id`,`item`),
  CONSTRAINT `FK_nxtgn_crafting_recipe_results_nxtgn_crafting_recipes` FOREIGN KEY (`recipe_id`) REFERENCES `nxtgn_crafting_recipes` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_recipe_results`
INSERT INTO `nxtgn_crafting_recipe_results` (`recipe_id`, `item`, `count`, `metadata`) VALUES
('13132d77-ab3c-4af4-9435-e7875bbc6ee6', 'WEAPON_GADGETPISTOL', 1, NULL),
('r0000001-0000-0000-0000-000000000001', 'weapon_bat', 1, NULL),
('r0000001-0000-0000-0000-000000000002', 'pistol_ammo', 1, NULL),
('r0000001-0000-0000-0000-000000000003', 'bandage', 1, NULL);

-- Structure for `nxtgn_crafting_recipes`
DROP TABLE IF EXISTS `nxtgn_crafting_recipes`;
CREATE TABLE `nxtgn_crafting_recipes` (
  `uuid` varchar(36) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `category` varchar(36) NOT NULL,
  `required_level` int(11) DEFAULT NULL,
  `required_category_level` int(11) DEFAULT NULL,
  `crafting_time` int(11) NOT NULL DEFAULT 10,
  `xp_reward` int(11) DEFAULT 25,
  `prop_model` varchar(50) DEFAULT NULL,
  `prop_rot_x` float DEFAULT NULL,
  `prop_rot_y` float DEFAULT NULL,
  `prop_rot_z` float DEFAULT NULL,
  `prop_offset_x` float DEFAULT NULL,
  `prop_offset_y` float DEFAULT NULL,
  `prop_offset_z` float DEFAULT NULL,
  `cooldown_limit` int(11) DEFAULT NULL,
  `cooldown_window` int(11) DEFAULT NULL,
  `order_index` int(11) DEFAULT NULL,
  `failure_chance` int(11) DEFAULT NULL,
  `failure_mode` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `FK_nxtgn_crafting_recipes_nxtgn_crafting_categories` (`category`),
  CONSTRAINT `FK_nxtgn_crafting_recipes_nxtgn_crafting_categories` FOREIGN KEY (`category`) REFERENCES `nxtgn_crafting_categories` (`uuid`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `nxtgn_crafting_recipes`
INSERT INTO `nxtgn_crafting_recipes` (`uuid`, `title`, `description`, `category`, `required_level`, `required_category_level`, `crafting_time`, `xp_reward`, `prop_model`, `prop_rot_x`, `prop_rot_y`, `prop_rot_z`, `prop_offset_x`, `prop_offset_y`, `prop_offset_z`, `cooldown_limit`, `cooldown_window`, `order_index`, `failure_chance`, `failure_mode`) VALUES
('13132d77-ab3c-4af4-9435-e7875bbc6ee6', 'Pistola 9-mm', 'Pistola de defesa pessoal e uso policial.', 'c0000001-0000-0000-0000-000000000002', 0, 0, 10, 50, 'W_PI_PISTOL', 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL),
('r0000001-0000-0000-0000-000000000001', 'Bat', 'A solid bat, versatile for self-defense.', 'c0000001-0000-0000-0000-000000000001', 3, NULL, 25, 25, 'p_cs_bbbat_01', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('r0000001-0000-0000-0000-000000000002', 'Pistol Ammunition', 'Reliable ammunition for pistols.', 'c0000001-0000-0000-0000-000000000001', 5, NULL, 15, 25, 'prop_ld_ammo_pack_01', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('r0000001-0000-0000-0000-000000000003', 'Bandagem', 'Bandagem para curativo de ferimentos leve.', 'c0000001-0000-0000-0000-000000000003', 0, 0, 5, 25, 'imp_prop_impexp_tape_01', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- Structure for `occasion_vehicles`
DROP TABLE IF EXISTS `occasion_vehicles`;
CREATE TABLE `occasion_vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seller` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plate` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mods` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `occasionid` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `occasionId` (`occasionid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `ox_doorlock`
DROP TABLE IF EXISTS `ox_doorlock`;
CREATE TABLE `ox_doorlock` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `ox_doorlock`
INSERT INTO `ox_doorlock` (`id`, `name`, `data`) VALUES
(1, 'vangelico_jewellery', '{"maxDistance":2,"groups":{"police":0},"doors":[{"model":1425919976,"coords":{"x":-631.9553833007813,"y":-236.33326721191407,"z":38.2065315246582},"heading":306},{"model":9467943,"coords":{"x":-630.426513671875,"y":-238.4375457763672,"z":38.2065315246582},"heading":306}],"state":1,"coords":{"x":-631.19091796875,"y":-237.38540649414063,"z":38.2065315246582},"hideUi":true}'),
(2, 'BigBankThermite1', '{"heading":160,"doors":false,"maxDistance":2,"hideUi":true,"groups":{"police":0},"coords":{"x":251.85757446289063,"y":221.0654754638672,"z":101.83240509033203},"model":-1508355822,"state":1,"autolock":1800}'),
(3, 'BigBankThermite2', '{"coords":{"x":261.3004150390625,"y":214.50514221191407,"z":101.83240509033203},"autolock":1800,"maxDistance":2,"groups":{"police":0},"model":-1508355822,"doors":false,"hideUi":true,"heading":250,"state":1}'),
(4, 'BigBankLPDoor', '{"coords":{"x":256.3115539550781,"y":220.65785217285157,"z":106.42955780029297},"autolock":1800,"maxDistance":2,"model":-222270721,"doors":false,"lockpick":true,"hideUi":true,"heading":340,"state":1,"lockpickDifficulty":["hard"]}'),
(5, 'PaletoThermiteDoor', '{"coords":{"x":-106.47130584716797,"y":6476.15771484375,"z":31.95479965209961},"autolock":1800,"maxDistance":2,"groups":{"police":0},"model":1309269072,"doors":false,"hideUi":true,"heading":315,"state":1}'),
(6, 'BigBankRedCardDoor', '{"coords":{"x":262.1980895996094,"y":222.518798828125,"z":106.42955780029297},"autolock":1800,"maxDistance":2,"groups":{"police":0},"model":746855201,"doors":false,"hideUi":true,"heading":250,"state":1}'),
(7, 'teste', '{"doors":false,"coords":{"x":-356.0904846191406,"y":-134.77142333984376,"z":40.01295471191406},"maxDistance":2,"model":-550347177,"heading":250,"state":1}');

-- Structure for `ox_inventory`
DROP TABLE IF EXISTS `ox_inventory`;
CREATE TABLE `ox_inventory` (
  `owner` varchar(60) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `data` longtext DEFAULT NULL,
  `lastupdated` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  UNIQUE KEY `owner` (`owner`,`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Data for `ox_inventory`
INSERT INTO `ox_inventory` (`owner`, `name`, `data`, `lastupdated`) VALUES
('', 'pr_carkeys_bag_AI4NCJ7SES33', '[{"slot":2,"name":"carkey_permanent","metadata":{"code":"RX057NJM38R2","modelo":"jester4","barcode":"RX057NJM38R2","plate":"27DML069","proprietario":"Pierre Mkz","label":"Chave Original — 27DML069"},"count":1},{"slot":3,"name":"carkey_permanent","metadata":{"code":"DNGJQYE520S9","modelo":"jester4","barcode":"DNGJQYE520S9","plate":"27DML069","proprietario":"Pierre Mkz","label":"Modelo: jester4\\nPlaca: 27DML069\\nProprietário: Pierre Mkz\\nCode: DNGJQYE520S9"},"count":1}]', 1776204300000.0),
('', 'pr_carkeys_bag_FV0ZUQ4QCNXH', '[{"name":"carkey_permanent","count":1,"metadata":{"label":"Modelo: 240sx\\nPlaca: 7JQ835DD\\nProprietario: Pierre Mkz\\nSerial: 682476BRS183331","barcode":"682476BRS183331","distance":8,"plate":"7JQ835DD","proprietario":"Pierre Mkz","motor":0,"modelo":"240sx","sound":"tranca_1","code":"682476BRS183331"},"slot":1},{"name":"carkey_copy","count":1,"metadata":{"plate":"85JRM020","label":"    Modelo: omnis\\n    Placa: 85JRM020\\n    Proprietário: Pierre Mkz\\n    Serial: MELILJRI6DYZ\\n    ","proprietario":"Pierre Mkz","modelo":"omnis","barcode":"MELILJRI6DYZ","code":"MELILJRI6DYZ"},"slot":15},{"name":"carkey_copy","count":1,"metadata":{"plate":"06SRV267","label":"Modelo: jester4\\nPlaca: 06SRV267\\nProprietario: Pierre Mkz\\nSerial: 417304LSR268776","proprietario":"Pierre Mkz","modelo":"jester4","barcode":"417304LSR268776","code":"417304LSR268776"},"slot":25},{"name":"carkey_permanent","count":1,"metadata":{"plate":"06SRV267","label":"Modelo: jester4\\nPlaca: 06SRV267\\nProprietario: Pierre Mkz\\nSerial: 480722TBP233572","proprietario":"Pierre Mkz","modelo":"jester4","barcode":"480722TBP233572","code":"480722TBP233572"},"slot":20},{"name":"carkey_permanent","count":1,"metadata":{"label":"Modelo: 240sx\\nPlaca: 9TT664RY\\nProprietario: Pierre Mkz\\nSerial: 653920CKA584915","barcode":"653920CKA584915","distance":30,"plate":"9TT664RY","code":"653920CKA584915","motor":true,"modelo":"240sx","sound":"tranca_2","proprietario":"Pierre Mkz"},"slot":21}]', 1776999601000.0),
('', 'pr_carkeys_bag_199051LKD162580', '[{"slot":1,"name":"carkey_permanent","count":1,"metadata":{"distance":25,"motor":true,"proprietario":"Pierre Mkz","sound":"tranca_2","label":"Modelo: 240sx\\nPlaca: 1PB999YE\\nProprietario: Pierre Mkz\\nSerial: 510803AKJ670147","plate":"1PB999YE","barcode":"510803AKJ670147","code":"510803AKJ670147","modelo":"240sx"}},{"slot":2,"name":"carkey_permanent","count":1,"metadata":{"modelo":"jester4","motor":0,"proprietario":"Pierre Mkz","sound":"tranca_1","distance":8,"plate":"68LEF814","barcode":"711250TTL326995","label":"Modelo: jester4\\nPlaca: 68LEF814\\nProprietario: Pierre Mkz\\nSerial: 711250TTL326995","code":"711250TTL326995"}},{"slot":6,"name":"carkey_permanent","count":1,"metadata":{"distance":19,"motor":true,"label":"Modelo: jester4\\nPlaca: 27DML069\\nProprietario: Pierre Mkz\\nSerial: 432706XNH465765","sound":"tranca_2","code":"432706XNH465765","plate":"27DML069","barcode":"432706XNH465765","proprietario":"Pierre Mkz","modelo":"jester4"}}]', 1777165500000.0),
('', 'pr_carkeys_bag_858784IGV748546', '[{"name":"carkey_permanent","count":1,"metadata":{"label":"Modelo: sultanrs\\nPlaca: 48DEQ796\\nProprietario: Pierre Mkz\\nSerial: 582232VYO848095","barcode":"582232VYO848095","sound":"tranca_2","plate":"48DEQ796","code":"582232VYO848095","motor":0,"modelo":"sultanrs","distance":30,"proprietario":"Pierre Mkz"},"slot":1},{"name":"carkey_permanent","count":1,"metadata":{"label":"Modelo: 240sx\\nPlaca: 7JQ835DD\\nProprietario: Pierre Mkz\\nSerial: 147823FAV946792","barcode":"147823FAV946792","distance":5,"plate":"7JQ835DD","code":"147823FAV946792","motor":0,"modelo":"240sx","sound":"tranca_1","proprietario":"Pierre Mkz"},"slot":2},{"name":"carkey_permanent","count":1,"metadata":{"label":"Modelo: jester4\\nPlaca: 27DML069\\nProprietario: Pierre Mkz\\nSerial: 432706XNH465765","barcode":"432706XNH465765","distance":5,"plate":"27DML069","sound":"tranca_1","motor":0,"modelo":"jester4","code":"432706XNH465765","proprietario":"Pierre Mkz"},"slot":6}]', 1776966300000.0),
('', 'hostage_npc_robber_88', '[{"metadata":{"serial":"282593IDA612981","durability":99.00000000000003,"registered":"Pierre Mkz","components":[],"ammo":18},"name":"WEAPON_APPISTOL","count":1,"slot":1},{"name":"ammo-9","count":4972,"slot":2}]', 1781574000000.0),
('', 'hostage_npc_robber_49', '[{"metadata":{"serial":"314430NJC759977","durability":100,"registered":"Pierre Mkz","components":[],"ammo":18},"name":"WEAPON_APPISTOL","count":1,"slot":1},{"name":"ammo-9","count":4982,"slot":2}]', 1781574300000.0),
('', 'hostage_npc_robber_25', '[{"name":"ammo-9","count":4938,"slot":1},{"metadata":{"serial":"192514XSV766771","durability":95.60000000000001,"registered":"Pierre Mkz","components":[],"ammo":18},"name":"WEAPON_APPISTOL","count":1,"slot":2}]', 1781575800000.0),
('', 'hostage_npc_search_124', NULL, 1781576400000.0),
('', 'backpack_898975', '[{"slot":6,"name":"lockpick","count":2},{"slot":11,"name":"plastic","count":6}]', 1782162600000.0),
('', 'backpack_558933', '[{"slot":1,"name":"kitnitro","count":1},{"slot":6,"name":"nitro2","metadata":{"Libras":100,"empty":false,"unusable":false,"percent":100,"item":"nitro2","Shot":"100/100 (100%)","flameColor":"#4000ff","Forca":25.0,"bottlePower":25.0,"maxShot":100,"bottleSize":100,"cor do nitro":"#4000ff","description":"Shot: 100/100 (100%) | Cor: #4000ff | Forca: 25.0","shot":100},"count":1},{"slot":11,"name":"nitro1","metadata":{"Libras":50,"empty":true,"maxShot":50,"unusable":true,"bottleSize":50,"item":"nitro1","flameColor":"#6600cc","Shot":"0/50 (0%)","Forca":85.0,"bottlePower":85.0,"status":"inutilizavel","percent":0,"cor do nitro":"#6600cc","description":"Shot: 0/50 (0%) | Cor: #6600cc | Forca: 85.0","shot":0},"count":1}]', 1782334200000.0);

-- Structure for `pa_vehicleshop_player_level`
DROP TABLE IF EXISTS `pa_vehicleshop_player_level`;
CREATE TABLE `pa_vehicleshop_player_level` (
  `citizenid` varchar(50) NOT NULL,
  `level` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `pa_vehicleshop_player_level`
INSERT INTO `pa_vehicleshop_player_level` (`citizenid`, `level`) VALUES
('ETK100KY', 4);

-- Structure for `pa_vehicleshop_showroom_vehicles`
DROP TABLE IF EXISTS `pa_vehicleshop_showroom_vehicles`;
CREATE TABLE `pa_vehicleshop_showroom_vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dealershipId` int(11) DEFAULT NULL,
  `data` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- Data for `pa_vehicleshop_showroom_vehicles`
INSERT INTO `pa_vehicleshop_showroom_vehicles` (`id`, `dealershipId`, `data`) VALUES
(2, 1, '[{"spotId":2,"coords":{"w":3.35999989509582,"x":-53.56000137329101,"y":-1116.8399658203126,"z":25.79000091552734}},{"spotId":3,"vehicle":2922754,"vehicleModel":"brioso","coords":{"w":1.12999999523162,"x":-56.29999923706055,"y":-1116.969970703125,"z":25.65999984741211}},{"spotId":4,"vehicle":2923010,"vehicleModel":"issi4","coords":{"w":1.44000005722045,"x":-59.18000030517578,"y":-1116.8900146484376,"z":26.17000007629394}}]');

-- Structure for `pa_vehicleshop_stocks`
DROP TABLE IF EXISTS `pa_vehicleshop_stocks`;
CREATE TABLE `pa_vehicleshop_stocks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dealershipId` int(11) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Data for `pa_vehicleshop_stocks`
INSERT INTO `pa_vehicleshop_stocks` (`id`, `dealershipId`, `data`) VALUES
(1, 1, '[{"model":"asbo","hidden":false,"stock":3},{"model":"blista","hidden":true,"stock":3},{"model":"brioso","hidden":true,"stock":4},{"stock":4,"model":"club"},{"stock":4,"model":"dilettante"},{"stock":4,"model":"dilettante2"},{"stock":4,"model":"kanjo"},{"stock":4,"model":"issi2"},{"stock":4,"model":"issi3"},{"stock":4,"model":"issi4"},{"stock":4,"model":"issi5"},{"stock":4,"model":"issi6"},{"stock":4,"model":"panto"},{"stock":4,"model":"prairie"},{"stock":4,"model":"rhapsody"},{"stock":4,"model":"brioso2"},{"stock":4,"model":"weevil"},{"stock":4,"model":"issi7"},{"stock":4,"model":"blista2"},{"stock":4,"model":"blista3"},{"stock":4,"model":"brioso3"},{"stock":4,"model":"boor"},{"stock":4,"model":"asea"},{"stock":4,"model":"asterope"},{"stock":4,"model":"cog55"},{"stock":4,"model":"cognoscenti"},{"stock":4,"model":"emperor"},{"stock":4,"model":"fugitive"},{"stock":4,"model":"glendale"},{"stock":4,"model":"glendale2"},{"stock":4,"model":"ingot"},{"stock":4,"model":"intruder"},{"stock":4,"model":"premier"},{"stock":4,"model":"primo"},{"stock":4,"model":"primo2"},{"stock":4,"model":"regina"},{"stock":4,"model":"stafford"},{"stock":4,"model":"stanier"},{"stock":4,"model":"stratum"},{"stock":4,"model":"stretch"},{"stock":4,"model":"superd"},{"stock":4,"model":"surge"},{"stock":4,"model":"tailgater"},{"stock":4,"model":"warrener"},{"stock":4,"model":"washington"},{"stock":4,"model":"tailgater2"},{"stock":4,"model":"cinquemila"},{"stock":4,"model":"deity"},{"stock":4,"model":"oracle"},{"stock":4,"model":"schafter2"},{"stock":4,"model":"warrener2"},{"stock":4,"model":"rhinehart"},{"stock":4,"model":"eudora"},{"stock":4,"model":"baller"},{"stock":4,"model":"baller2"},{"stock":4,"model":"baller3"},{"stock":4,"model":"baller4"},{"stock":4,"model":"baller5"},{"stock":4,"model":"baller6"},{"stock":4,"model":"iwagen"},{"stock":4,"model":"astron"},{"stock":4,"model":"baller7"},{"stock":4,"model":"baller8"},{"stock":4,"model":"jubilee"},{"stock":4,"model":"bjxl"},{"stock":4,"model":"cavalcade"},{"stock":4,"model":"cavalcade2"},{"stock":4,"model":"contender"},{"stock":4,"model":"dubsta"},{"stock":4,"model":"dubsta2"},{"stock":4,"model":"fq2"},{"stock":4,"model":"granger"},{"stock":4,"model":"gresley"},{"stock":4,"model":"habanero"},{"stock":4,"model":"huntley"},{"stock":4,"model":"landstalker"},{"stock":4,"model":"landstalker2"},{"stock":4,"model":"novak"},{"stock":4,"model":"patriot"},{"stock":4,"model":"patriot2"},{"stock":4,"model":"radi"},{"stock":4,"model":"rebla"},{"stock":4,"model":"rocoto"},{"stock":4,"model":"seminole"},{"stock":4,"model":"seminole2"},{"stock":4,"model":"serrano"},{"stock":4,"model":"toros"},{"stock":4,"model":"xls"},{"stock":4,"model":"granger2"},{"stock":4,"model":"patriot3"},{"model":"comet7","stock":4,"hidden":true},{"stock":4,"model":"cogcabrio"},{"stock":4,"model":"exemplar"},{"stock":4,"model":"f620"},{"stock":4,"model":"felon"},{"stock":4,"model":"felon2"},{"stock":4,"model":"jackal"},{"stock":4,"model":"oracle2"},{"stock":4,"model":"sentinel"},{"stock":4,"model":"sentinel2"},{"stock":4,"model":"windsor"},{"stock":4,"model":"windsor2"},{"stock":4,"model":"zion"},{"stock":4,"model":"zion2"},{"stock":4,"model":"previon"},{"stock":4,"model":"champion"},{"stock":4,"model":"futo"},{"stock":4,"model":"sentinel3"},{"stock":4,"model":"kanjosj"},{"stock":4,"model":"postlude"},{"stock":4,"model":"tahoma"},{"stock":4,"model":"broadway"},{"stock":4,"model":"blade"},{"stock":4,"model":"buccaneer"},{"stock":4,"model":"buccaneer2"},{"stock":4,"model":"chino"},{"stock":4,"model":"chino2"},{"stock":4,"model":"clique"},{"stock":4,"model":"coquette3"},{"stock":3,"model":"deviant"},{"stock":4,"model":"dominator"},{"stock":4,"model":"dominator2"},{"stock":4,"model":"dominator3"},{"stock":4,"model":"dominator4"},{"stock":4,"model":"dominator7"},{"stock":4,"model":"dominator8"},{"stock":4,"model":"dukes"},{"stock":4,"model":"dukes2"},{"stock":4,"model":"dukes3"},{"stock":4,"model":"faction"},{"stock":4,"model":"faction2"},{"stock":4,"model":"faction3"},{"stock":4,"model":"ellie"},{"stock":4,"model":"gauntlet"},{"stock":4,"model":"gauntlet2"},{"stock":4,"model":"gauntlet3"},{"stock":4,"model":"gauntlet4"},{"stock":4,"model":"gauntlet5"},{"stock":4,"model":"hermes"},{"stock":4,"model":"hotknife"},{"stock":4,"model":"hustler"},{"stock":4,"model":"impaler"},{"stock":4,"model":"impaler2"},{"stock":4,"model":"impaler3"},{"stock":4,"model":"impaler4"},{"stock":4,"model":"imperator"},{"stock":4,"model":"imperator2"},{"stock":4,"model":"imperator3"},{"stock":4,"model":"lurcher"},{"stock":4,"model":"nightshade"},{"stock":4,"model":"phoenix"},{"stock":4,"model":"picador"},{"stock":4,"model":"ratloader2"},{"stock":4,"model":"ruiner"},{"stock":4,"model":"ruiner2"},{"stock":4,"model":"sabregt"},{"stock":4,"model":"sabregt2"},{"stock":4,"model":"slamvan"},{"stock":4,"model":"slamvan2"},{"stock":4,"model":"slamvan3"},{"stock":4,"model":"stalion"},{"stock":4,"model":"stalion2"},{"stock":4,"model":"tampa"},{"stock":4,"model":"tulip"},{"stock":4,"model":"vamos"},{"stock":4,"model":"vigero"},{"stock":4,"model":"virgo"},{"stock":4,"model":"virgo2"},{"stock":4,"model":"virgo3"},{"stock":4,"model":"voodoo"},{"stock":4,"model":"yosemite"},{"stock":4,"model":"yosemite2"},{"stock":4,"model":"buffalo4"},{"stock":4,"model":"manana"},{"stock":4,"model":"manana2"},{"stock":4,"model":"tampa2"},{"stock":4,"model":"ruiner4"},{"stock":4,"model":"vigero2"},{"stock":4,"model":"weevil2"},{"stock":4,"model":"buffalo5"},{"stock":4,"model":"tulip2"},{"stock":4,"model":"clique2"},{"stock":4,"model":"brigham"},{"stock":4,"model":"greenwood"},{"stock":4,"model":"ardent"},{"stock":4,"model":"btype"},{"stock":4,"model":"btype2"},{"stock":4,"model":"btype3"},{"stock":4,"model":"casco"},{"stock":4,"model":"deluxo"},{"stock":4,"model":"dynasty"},{"stock":4,"model":"fagaloa"},{"stock":4,"model":"feltzer3"},{"stock":4,"model":"gt500"},{"stock":4,"model":"infernus2"},{"stock":4,"model":"jb700"},{"stock":4,"model":"jb7002"},{"stock":4,"model":"mamba"},{"stock":4,"model":"michelli"},{"stock":4,"model":"monroe"},{"stock":4,"model":"nebula"},{"stock":4,"model":"peyote"},{"stock":4,"model":"peyote3"},{"stock":4,"model":"pigalle"},{"stock":4,"model":"rapidgt3"},{"stock":4,"model":"retinue"},{"stock":4,"model":"retinue2"},{"stock":4,"model":"savestra"},{"stock":4,"model":"stinger"},{"stock":4,"model":"stingergt"},{"stock":4,"model":"stromberg"},{"stock":4,"model":"swinger"},{"stock":4,"model":"torero"},{"stock":4,"model":"tornado"},{"stock":4,"model":"tornado2"},{"stock":4,"model":"tornado5"},{"stock":4,"model":"turismo2"},{"stock":4,"model":"viseris"},{"stock":4,"model":"z190"},{"stock":4,"model":"ztype"},{"stock":4,"model":"zion3"},{"stock":4,"model":"cheburek"},{"stock":4,"model":"toreador"},{"stock":4,"model":"peyote2"},{"stock":4,"model":"coquette2"},{"stock":4,"model":"alpha"},{"stock":4,"model":"banshee"},{"stock":4,"model":"bestiagts"},{"stock":3,"model":"buffalo"},{"stock":4,"model":"buffalo2"},{"stock":4,"model":"carbonizzare"},{"stock":4,"model":"comet2"},{"stock":2,"model":"comet3"},{"stock":4,"model":"comet4"},{"model":"comet5","stock":4,"hidden":true},{"stock":4,"model":"coquette"},{"stock":4,"model":"coquette4"},{"stock":4,"model":"drafter"},{"stock":4,"model":"elegy"},{"stock":4,"model":"elegy2"},{"stock":4,"model":"feltzer2"},{"stock":4,"model":"flashgt"},{"stock":4,"model":"furoregt"},{"stock":4,"model":"gb200"},{"stock":4,"model":"komoda"},{"stock":4,"model":"imorgon"},{"stock":4,"model":"italigto"},{"stock":4,"model":"jugular"},{"stock":4,"model":"jester"},{"stock":4,"model":"jester2"},{"stock":4,"model":"jester3"},{"stock":4,"model":"khamelion"},{"stock":4,"model":"kuruma"},{"stock":4,"model":"kuruma2"},{"stock":4,"model":"locust"},{"stock":4,"model":"lynx"},{"stock":4,"model":"massacro"},{"stock":4,"model":"massacro2"},{"stock":4,"model":"neo"},{"stock":4,"model":"neon"},{"stock":4,"model":"ninef"},{"stock":4,"model":"ninef2"},{"stock":4,"model":"omnis"},{"stock":4,"model":"paragon"},{"stock":4,"model":"pariah"},{"stock":4,"model":"penumbra"},{"stock":4,"model":"penumbra2"},{"stock":4,"model":"rapidgt"},{"stock":4,"model":"rapidgt2"},{"stock":4,"model":"raptor"},{"stock":4,"model":"revolter"},{"stock":4,"model":"ruston"},{"stock":4,"model":"schafter3"},{"stock":4,"model":"schafter4"},{"stock":4,"model":"schlagen"},{"stock":4,"model":"schwarzer"},{"stock":4,"model":"seven70"},{"stock":4,"model":"specter"},{"stock":4,"model":"streiter"},{"stock":4,"model":"sugoi"},{"stock":4,"model":"sultan"},{"stock":4,"model":"sultan2"},{"stock":4,"model":"surano"},{"stock":4,"model":"tropos"},{"stock":4,"model":"verlierer2"},{"stock":4,"model":"vstr"},{"stock":4,"model":"italirsx"},{"stock":4,"model":"zr350"},{"stock":4,"model":"calico"},{"stock":4,"model":"futo2"},{"stock":4,"model":"euros"},{"stock":4,"model":"jester4"},{"stock":4,"model":"remus"},{"stock":4,"model":"comet6"},{"stock":4,"model":"growler"},{"stock":4,"model":"vectre"},{"stock":4,"model":"cypher"},{"stock":4,"model":"sultan3"},{"stock":4,"model":"rt3000"},{"stock":4,"model":"sultanrs"},{"stock":4,"model":"visione"},{"stock":4,"model":"cheetah2"},{"stock":4,"model":"stingertt"},{"stock":4,"model":"omnisegt"},{"stock":4,"model":"sentinel4"},{"stock":4,"model":"sm722"},{"stock":4,"model":"tenf"},{"stock":4,"model":"tenf2"},{"stock":4,"model":"everon2"},{"stock":4,"model":"issi8"},{"stock":4,"model":"corsita"},{"stock":4,"model":"gauntlet6"},{"stock":4,"model":"coureur"},{"stock":4,"model":"r300"},{"stock":4,"model":"panthere"},{"model":"adder","hidden":true,"stock":4},{"stock":3,"model":"autarch"},{"stock":4,"model":"banshee2"},{"stock":4,"model":"bullet"},{"stock":4,"model":"cheetah"},{"stock":4,"model":"cyclone"},{"stock":4,"model":"entity2"},{"stock":4,"model":"entityxf"},{"stock":3,"model":"emerus"},{"stock":4,"model":"fmj"},{"stock":4,"model":"furia"},{"stock":4,"model":"gp1"},{"stock":4,"model":"infernus"},{"stock":4,"model":"italigtb"},{"stock":4,"model":"italigtb2"},{"stock":4,"model":"krieger"},{"stock":4,"model":"le7b"},{"stock":4,"model":"nero"},{"stock":4,"model":"nero2"},{"stock":4,"model":"osiris"},{"stock":4,"model":"penetrator"},{"stock":4,"model":"pfister811"},{"stock":4,"model":"prototipo"},{"stock":4,"model":"reaper"},{"stock":4,"model":"s80"},{"stock":4,"model":"sc1"},{"stock":4,"model":"sheava"},{"stock":4,"model":"t20"},{"stock":4,"model":"taipan"},{"stock":4,"model":"tempesta"},{"stock":4,"model":"tezeract"},{"stock":4,"model":"thrax"},{"stock":4,"model":"tigon"},{"stock":4,"model":"turismor"},{"stock":4,"model":"tyrant"},{"stock":4,"model":"tyrus"},{"stock":4,"model":"vacca"},{"stock":4,"model":"vagner"},{"stock":4,"model":"voltic"},{"stock":4,"model":"voltic2"},{"stock":4,"model":"xa21"},{"stock":4,"model":"zentorno"},{"stock":4,"model":"zorrusso"},{"stock":4,"model":"ignus"},{"stock":4,"model":"zeno"},{"stock":4,"model":"deveste"},{"stock":4,"model":"lm87"},{"stock":4,"model":"torero2"},{"stock":4,"model":"entity3"},{"stock":4,"model":"virtue"},{"stock":4,"model":"akuma"},{"stock":4,"model":"avarus"},{"stock":4,"model":"bagger"},{"stock":4,"model":"bati"},{"stock":4,"model":"bati2"},{"stock":4,"model":"bf400"},{"stock":4,"model":"carbonrs"},{"stock":4,"model":"chimera"},{"stock":4,"model":"cliffhanger"},{"stock":4,"model":"daemon"},{"stock":4,"model":"daemon2"},{"stock":4,"model":"defiler"},{"stock":4,"model":"deathbike"},{"stock":4,"model":"deathbike2"},{"stock":4,"model":"deathbike3"},{"stock":4,"model":"diablous"},{"stock":4,"model":"diablous2"},{"stock":4,"model":"double"},{"stock":4,"model":"enduro"},{"stock":4,"model":"esskey"},{"stock":4,"model":"faggio"},{"stock":4,"model":"faggio2"},{"stock":4,"model":"faggio3"},{"stock":4,"model":"fcr"},{"stock":4,"model":"fcr2"},{"stock":4,"model":"gargoyle"},{"stock":4,"model":"hakuchou"},{"stock":4,"model":"hakuchou2"},{"stock":4,"model":"hexer"},{"stock":4,"model":"innovation"},{"stock":4,"model":"lectro"},{"stock":4,"model":"manchez"},{"stock":4,"model":"nemesis"},{"stock":4,"model":"nightblade"},{"stock":4,"model":"oppressor"},{"stock":4,"model":"pcj"},{"stock":4,"model":"ratbike"},{"stock":4,"model":"ruffian"},{"stock":4,"model":"sanchez"},{"stock":4,"model":"sanchez2"},{"stock":4,"model":"sanctus"},{"stock":4,"model":"shotaro"},{"stock":4,"model":"sovereign"},{"stock":4,"model":"stryder"},{"stock":4,"model":"thrust"},{"stock":4,"model":"vader"},{"stock":4,"model":"vindicator"},{"stock":4,"model":"vortex"},{"stock":4,"model":"wolfsbane"},{"stock":4,"model":"zombiea"},{"stock":4,"model":"zombieb"},{"stock":4,"model":"manchez2"},{"stock":4,"model":"shinobi"},{"stock":4,"model":"reever"},{"stock":4,"model":"manchez3"},{"stock":4,"model":"powersurge"},{"stock":3,"model":"bfinjection"},{"stock":3,"model":"bifta"},{"stock":4,"model":"blazer"},{"stock":4,"model":"blazer2"},{"stock":4,"model":"blazer3"},{"stock":4,"model":"blazer4"},{"stock":4,"model":"blazer5"},{"stock":4,"model":"brawler"},{"stock":4,"model":"caracara"},{"stock":4,"model":"caracara2"},{"stock":4,"model":"dubsta3"},{"stock":4,"model":"dune"},{"stock":4,"model":"everon"},{"stock":4,"model":"freecrawler"},{"stock":4,"model":"hellion"},{"stock":4,"model":"kalahari"},{"stock":4,"model":"kamacho"},{"stock":4,"model":"mesa3"},{"stock":4,"model":"outlaw"},{"stock":4,"model":"rancherxl"},{"stock":4,"model":"rebel2"},{"stock":4,"model":"riata"},{"stock":4,"model":"sandking"},{"stock":4,"model":"sandking2"},{"stock":4,"model":"trophytruck"},{"stock":4,"model":"trophytruck2"},{"stock":4,"model":"vagrant"},{"stock":4,"model":"verus"},{"stock":4,"model":"winky"},{"stock":4,"model":"yosemite3"},{"stock":4,"model":"mesa"},{"stock":4,"model":"ratel"},{"stock":4,"model":"l35"},{"stock":4,"model":"monstrociti"},{"stock":4,"model":"draugur"},{"stock":4,"model":"guardian"},{"stock":4,"model":"mixer2"},{"stock":4,"model":"tiptruck2"},{"stock":4,"model":"tiptruck"},{"stock":4,"model":"rubble"},{"stock":4,"model":"mixer"},{"stock":4,"model":"flatbed"},{"stock":4,"model":"dump"},{"stock":4,"model":"bulldozer"},{"stock":4,"model":"handler"},{"stock":4,"model":"cutter"},{"stock":4,"model":"slamtruck"},{"stock":4,"model":"caddy3"},{"stock":4,"model":"caddy2"},{"stock":4,"model":"caddy3"},{"stock":4,"model":"utillitruck"},{"stock":4,"model":"utillitruck2"},{"stock":4,"model":"utillitruck3"},{"stock":4,"model":"tractor"},{"stock":4,"model":"tractor2"},{"stock":4,"model":"tractor3"},{"stock":4,"model":"towtruck"},{"stock":4,"model":"towtruck2"},{"stock":4,"model":"scrap"},{"stock":4,"model":"sadler"},{"stock":4,"model":"ripley"},{"stock":4,"model":"mower"},{"stock":4,"model":"forklift"},{"stock":4,"model":"docktug"},{"stock":4,"model":"airtug"},{"stock":4,"model":"bison"},{"stock":4,"model":"bobcatxl"},{"stock":4,"model":"burrito3"},{"stock":4,"model":"gburrito2"},{"stock":4,"model":"rumpo"},{"stock":4,"model":"journey"},{"stock":4,"model":"minivan"},{"stock":4,"model":"minivan2"},{"stock":4,"model":"paradise"},{"stock":4,"model":"rumpo3"},{"stock":4,"model":"speedo"},{"stock":4,"model":"speedo4"},{"stock":4,"model":"surfer"},{"stock":4,"model":"youga3"},{"stock":4,"model":"youga"},{"stock":4,"model":"youga2"},{"stock":4,"model":"youga4"},{"stock":4,"model":"moonbeam"},{"stock":4,"model":"moonbeam2"},{"stock":4,"model":"boxville"},{"stock":4,"model":"boxville2"},{"stock":4,"model":"boxville3"},{"stock":4,"model":"boxville4"},{"stock":4,"model":"boxville5"},{"stock":4,"model":"pony"},{"stock":4,"model":"pony2"},{"stock":4,"model":"journey2"},{"stock":4,"model":"surfer3"},{"stock":4,"model":"speedo5"},{"stock":4,"model":"mule2"},{"stock":4,"model":"mule3"},{"stock":4,"model":"taco"},{"stock":4,"model":"bmx"},{"stock":4,"model":"cruiser"},{"stock":4,"model":"fixter"},{"stock":4,"model":"scorcher"},{"stock":4,"model":"tribike"},{"stock":4,"model":"tribike2"},{"stock":4,"model":"tribike3"},{"stock":4,"model":"inductor"},{"stock":4,"model":"inductor2"},{"stock":4,"model":"dinghy4"},{"stock":4,"model":"avisa"},{"stock":4,"model":"patrolboat"},{"stock":4,"model":"longfin"},{"stock":4,"model":"tug"},{"stock":4,"model":"toro"},{"stock":4,"model":"toro2"},{"stock":4,"model":"submersible2"},{"stock":4,"model":"speeder"},{"stock":4,"model":"speeder2"},{"stock":4,"model":"tropic"},{"stock":4,"model":"tropic2"},{"stock":4,"model":"suntrap"},{"stock":4,"model":"submersible"},{"stock":4,"model":"squalo"},{"stock":4,"model":"seashark"},{"stock":4,"model":"seashark3"},{"stock":4,"model":"marquis"},{"stock":4,"model":"jetmax"},{"stock":4,"model":"dinghy"},{"stock":4,"model":"dinghy2"},{"stock":4,"model":"dinghy3"},{"stock":4,"model":"dinghy4"},{"stock":4,"model":"conada2"},{"stock":4,"model":"conada"},{"stock":4,"model":"seasparrow2"},{"stock":4,"model":"annihilator2"},{"stock":4,"model":"seasparrow"},{"stock":4,"model":"akula"},{"stock":4,"model":"hunter"},{"stock":4,"model":"havok"},{"stock":4,"model":"volatus"},{"stock":4,"model":"supervolito2"},{"stock":4,"model":"supervolito"},{"stock":4,"model":"swift2"},{"stock":4,"model":"valkyrie"},{"stock":4,"model":"savage"},{"stock":4,"model":"swift"},{"stock":4,"model":"annihilator"},{"stock":4,"model":"cargobob2"},{"stock":4,"model":"skylift"},{"stock":4,"model":"maverick"},{"stock":4,"model":"frogger"},{"stock":4,"model":"frogger2"},{"stock":4,"model":"cargobob"},{"stock":4,"model":"cargobob3"},{"stock":4,"model":"seasparrow3"},{"stock":4,"model":"buzzard"},{"stock":4,"model":"buzzard2"},{"stock":4,"model":"streamer216"},{"stock":4,"model":"raiju"},{"stock":4,"model":"alkonost"},{"stock":4,"model":"strikeforce"},{"stock":4,"model":"blimp3"},{"stock":4,"model":"avenger"},{"stock":4,"model":"avenger2"},{"stock":4,"model":"volatol"},{"stock":4,"model":"nokota"},{"stock":4,"model":"seabreeze"},{"stock":4,"model":"pyro"},{"stock":4,"model":"mogul"},{"stock":4,"model":"howard"},{"stock":4,"model":"bombushka"},{"stock":4,"model":"molotok"},{"stock":4,"model":"microlight"},{"stock":4,"model":"tula"},{"stock":4,"model":"rogue"},{"stock":4,"model":"starling"},{"stock":4,"model":"alphaz1"},{"stock":4,"model":"nimbus"},{"stock":4,"model":"luxor2"},{"stock":4,"model":"velum2"},{"stock":4,"model":"hydra"},{"stock":4,"model":"blimp2"},{"stock":4,"model":"dodo"},{"stock":4,"model":"miljet"},{"stock":4,"model":"besra"},{"stock":4,"model":"vestra"},{"stock":4,"model":"cargoplane"},{"stock":4,"model":"velum"},{"stock":4,"model":"titan"},{"stock":4,"model":"shamal"},{"stock":4,"model":"lazer"},{"stock":4,"model":"mammatus"},{"stock":4,"model":"stunt"},{"stock":4,"model":"luxor"},{"stock":4,"model":"jet"},{"stock":4,"model":"duster"},{"stock":4,"model":"cuban800"},{"stock":4,"model":"blimp"},{"stock":4,"model":"brickade"},{"stock":4,"model":"brickade2"},{"stock":4,"model":"pbus2"},{"stock":4,"model":"wastelander"},{"stock":4,"model":"rallytruck"},{"stock":4,"model":"metrotrain"},{"stock":4,"model":"freight"},{"stock":4,"model":"cablecar"},{"stock":4,"model":"trash"},{"stock":4,"model":"trash2"},{"stock":4,"model":"tourbus"},{"stock":4,"model":"taxi"},{"stock":4,"model":"rentalbus"},{"stock":4,"model":"coach"},{"stock":4,"model":"bus"},{"stock":4,"model":"airbus"},{"stock":4,"model":"riot"},{"stock":4,"model":"riot2"},{"stock":4,"model":"pbus"},{"stock":4,"model":"police"},{"stock":4,"model":"police2"},{"stock":4,"model":"police3"},{"stock":4,"model":"police4"},{"stock":4,"model":"sheriff"},{"stock":4,"model":"sheriff2"},{"stock":4,"model":"policeold1"},{"stock":4,"model":"policeold2"},{"stock":4,"model":"policet"},{"stock":4,"model":"policeb"},{"stock":4,"model":"polmav"},{"stock":4,"model":"ambulance"},{"stock":4,"model":"firetruk"},{"stock":4,"model":"lguard"},{"stock":4,"model":"seashark2"},{"stock":4,"model":"pranger"},{"stock":4,"model":"fbi"},{"stock":4,"model":"fbi2"},{"stock":4,"model":"predator"},{"stock":4,"model":"vetir"},{"stock":4,"model":"kosatka"},{"stock":4,"model":"minitank"},{"stock":4,"model":"scarab"},{"stock":4,"model":"terbyte"},{"stock":4,"model":"thruster"},{"stock":4,"model":"khanjali"},{"stock":4,"model":"chernobog"},{"stock":4,"model":"barrage"},{"stock":4,"model":"trailerlarge"},{"stock":4,"model":"halftrack"},{"stock":4,"model":"apc"},{"stock":4,"model":"trailersmall2"},{"stock":4,"model":"rhino"},{"stock":4,"model":"crusader"},{"stock":4,"model":"barracks"},{"stock":4,"model":"barracks2"},{"stock":4,"model":"barracks3"},{"stock":4,"model":"cerberus"},{"stock":4,"model":"pounder2"},{"stock":4,"model":"mule4"},{"stock":4,"model":"phantom3"},{"stock":4,"model":"hauler2"},{"stock":4,"model":"phantom2"},{"stock":4,"model":"mule5"},{"stock":4,"model":"stockade"},{"stock":4,"model":"pounder"},{"stock":4,"model":"phantom"},{"stock":4,"model":"packer"},{"stock":4,"model":"mule"},{"stock":4,"model":"hauler"},{"stock":4,"model":"biff"},{"stock":4,"model":"benson"},{"stock":4,"model":"openwheel2"},{"stock":4,"model":"openwheel1"},{"stock":4,"model":"formula2"},{"stock":4,"model":"formula"}]');

-- Structure for `pinel-crafting`
DROP TABLE IF EXISTS `pinel-crafting`;
CREATE TABLE `pinel-crafting` (
  `craft_id` int(11) NOT NULL AUTO_INCREMENT,
  `craft_name` varchar(50) DEFAULT NULL,
  `crafting` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`crafting`)),
  `blipdata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`blipdata`)),
  `jobs` longtext DEFAULT NULL,
  PRIMARY KEY (`craft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `pinel-crafting-items`
DROP TABLE IF EXISTS `pinel-crafting-items`;
CREATE TABLE `pinel-crafting-items` (
  `craft_id` int(11) DEFAULT NULL,
  `item` varchar(50) DEFAULT NULL,
  `item_label` varchar(50) DEFAULT NULL,
  `recipe` longtext DEFAULT NULL,
  `time` int(11) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `model` longtext DEFAULT NULL,
  `anim` longtext DEFAULT NULL,
  `level` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `pinel_blip`
DROP TABLE IF EXISTS `pinel_blip`;
CREATE TABLE `pinel_blip` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `pinel_core_staff`
DROP TABLE IF EXISTS `pinel_core_staff`;
CREATE TABLE `pinel_core_staff` (
  `citizenid` varchar(64) NOT NULL,
  `role` varchar(48) NOT NULL,
  `updated_at` bigint(20) NOT NULL,
  PRIMARY KEY (`citizenid`),
  KEY `idx_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `pinel_core_staff`
INSERT INTO `pinel_core_staff` (`citizenid`, `role`, `updated_at`) VALUES
('ETK100KY', 'group.admin', 1782427278);

-- Structure for `pinel_whitelist`
DROP TABLE IF EXISTS `pinel_whitelist`;
CREATE TABLE `pinel_whitelist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizen` varchar(50) NOT NULL,
  `fivem` varchar(80) DEFAULT NULL,
  `added_by` varchar(80) DEFAULT NULL,
  `discord` varchar(80) DEFAULT NULL,
  `name` varchar(120) DEFAULT NULL,
  `license` varchar(80) DEFAULT NULL,
  `whitelisted_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `citizen` (`citizen`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- Data for `pinel_whitelist`
INSERT INTO `pinel_whitelist` (`id`, `citizen`, `fivem`, `added_by`, `discord`, `name`, `license`, `whitelisted_at`) VALUES
(7, 'ETK100KY', 'fivem:16720039', 'ETK100KY', 'discord:340522406332465152', 'Pierre Mkz', 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 1782582931);

-- Structure for `pinel_whitelist_config`
DROP TABLE IF EXISTS `pinel_whitelist_config`;
CREATE TABLE `pinel_whitelist_config` (
  `id` int(11) NOT NULL,
  `config` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Data for `pinel_whitelist_config`
INSERT INTO `pinel_whitelist_config` (`id`, `config`) VALUES
(1, '{"completionCoords":{"w":323.7,"z":21.36,"y":-2745.97,"x":-1042.68},"successHeader":"Voce passou no exame de cidadania!","startExamHeader":"Exame de cidadania","failedContent":"Por favor, tente novamente.","questions":[{"question":"O que e Meta Gaming?","options":[{"value":true,"label":"Usar informacoes que seu personagem nao aprendeu dentro do roleplay."},{"value":false,"label":"Nao temer pela vida do personagem."},{"value":false,"label":"Usar vantagem fisica impossivel no roleplay."},{"value":false,"label":"Eu nao sei."}]},{"question":"O que e Power Gaming?","options":[{"value":true,"label":"Usar formas irreais de roleplay ou recusar roleplay para obter vantagem."},{"value":false,"label":"Atacar outro jogador sem motivo."},{"value":false,"label":"Usar informacoes de fora da cidade."},{"value":false,"label":"Eu nao sei."}]},{"question":"Voce pode usar software de trapaca de terceiros?","options":[{"value":true,"label":"Nao, isso nao e permitido sob nenhuma circunstancia."},{"value":false,"label":"Sim, se ninguem descobrir."},{"value":false,"label":"Somente com permissao de amigos."},{"value":false,"label":"Eu nao sei."}]},{"question":"Qual dos exemplos abaixo normalmente e uma zona segura?","options":[{"value":true,"label":"Hospitais."},{"value":false,"label":"Qualquer rua da cidade."},{"value":false,"label":"Bancos de parque."},{"value":false,"label":"Todos os lugares."}]},{"question":"O que significa falar fora do personagem?","options":[{"value":true,"label":"Falar como pessoa real dentro da cidade, quebrando o personagem."},{"value":false,"label":"Usar radio comunicador."},{"value":false,"label":"Falar baixo perto de outros players."},{"value":false,"label":"Eu nao sei."}]},{"question":"O que e RDM?","options":[{"value":true,"label":"Atacar ou matar outro jogador aleatoriamente sem desenvolvimento de RP."},{"value":false,"label":"Dirigir rapido em uma avenida."},{"value":false,"label":"Comprar comida sem falar."},{"value":false,"label":"Eu nao sei."}]}],"citizenZone":{"coords":{"z":285.0,"y":-821.15,"x":-73.34},"size":{"z":6.2,"y":22.2,"x":28.0}},"loadNotify":"Voce deve completar o exame de cidadania para jogar.","spawnCoords":{"w":78.8,"z":284.61,"y":-822.09,"x":-66.24},"startExamContent":"Todos os novos cidadaos devem passar no exame antes de jogar. Responda com calma e bom senso.","successContent":"Bem-vindo ao servidor.","percent":70,"failedHeader":"Voce falhou no exame de cidadania!","examCoords":{"z":285.35,"y":-814.4,"x":-68.24},"preExam":{"questions":[{"required":true,"placeholder":"Seu nome","max":100,"kind":"name","label":"Qual seu nome completo na vida real?","type":"input","min":3},{"required":true,"placeholder":"seu@email.com","max":50,"kind":"email","label":"Qual o seu e-mail?","type":"input","min":7},{"required":true,"placeholder":"9999999999","kind":"phone","label":"Qual o seu WhatsApp?","type":"number"}],"webhook":"","label":"Precisamos de algumas informacoes:","enabled":false,"formatPhone":true},"escapeNotify":"Voce deve completar o exame de cidadania para jogar.","enabled":true,"startExamLabel":"Iniciar exame de cidadania"}');

-- Structure for `player_groups`
DROP TABLE IF EXISTS `player_groups`;
CREATE TABLE `player_groups` (
  `citizenid` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grade` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`citizenid`,`type`,`group`),
  CONSTRAINT `fk_citizenid` FOREIGN KEY (`citizenid`) REFERENCES `players` (`citizenid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `player_groups`
INSERT INTO `player_groups` (`citizenid`, `group`, `type`, `grade`) VALUES
('ETK100KY', 'ballas', 'gang', 3),
('ETK100KY', 'mei_teste', 'job', 2),
('ETK100KY', 'police', 'job', 5),
('ETK100KY', 'teste', 'job', 1);

-- Structure for `player_jobs_activity`
DROP TABLE IF EXISTS `player_jobs_activity`;
CREATE TABLE `player_jobs_activity` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `job` varchar(255) NOT NULL,
  `last_checkin` int(11) NOT NULL,
  `last_checkout` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `last_checkout` (`last_checkout`) USING BTREE,
  KEY `citizenid_job` (`citizenid`,`job`) USING BTREE,
  CONSTRAINT `player_jobs_activity_ibfk_1` FOREIGN KEY (`citizenid`) REFERENCES `players` (`citizenid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `player_mails`
DROP TABLE IF EXISTS `player_mails`;
CREATE TABLE `player_mails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sender` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read` tinyint(4) DEFAULT 0,
  `mailid` int(11) DEFAULT NULL,
  `date` timestamp NULL DEFAULT current_timestamp(),
  `button` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `player_outfit_codes`
DROP TABLE IF EXISTS `player_outfit_codes`;
CREATE TABLE `player_outfit_codes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `outfitid` int(11) NOT NULL,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `FK_player_outfit_codes_player_outfits` (`outfitid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `player_outfits`
DROP TABLE IF EXISTS `player_outfits`;
CREATE TABLE `player_outfits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `outfitname` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `model` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `props` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `components` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `citizenid_outfitname_model` (`citizenid`,`outfitname`,`model`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `player_transactions`
DROP TABLE IF EXISTS `player_transactions`;
CREATE TABLE `player_transactions` (
  `id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isFrozen` int(11) DEFAULT 0,
  `transactions` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `player_transactions`
INSERT INTO `player_transactions` (`id`, `isFrozen`, `transactions`) VALUES
('ETK100KY', 0, '[{"message":"Pierre Mkz has transfered $811799","title":"Personal Account / ETK100KY","trans_id":"79b9303a-fb24-41b0-92f2-e220a6807dc1","issuer":"Pierre Mkz","receiver":"Teste MEI","time":1782176054,"trans_type":"withdraw","amount":811799},{"message":"Pierre Mkz has transfered $500000","title":"Personal Account / ETK100KY","trans_id":"125bf6c7-2f5e-4beb-8f0e-b1986c880096","issuer":"Pierre Mkz","receiver":"Teste MEI","time":1782176037,"trans_type":"withdraw","amount":500000},{"message":"Pierre Mkz has deposited $991083731571","title":"Personal Account / ETK100KY","trans_id":"6c55bd4f-0a51-454a-ba5a-087ce2e36bc9","issuer":"Pierre Mkz","receiver":"Pierre Mkz","time":1782175984,"trans_type":"deposit","amount":991083731571},{"message":"Pierre Mkz has deposited $446790114","title":"Personal Account / ETK100KY","trans_id":"9de6c0f7-0e61-4e11-aa88-daf0c5a23e49","issuer":"Pierre Mkz","receiver":"Pierre Mkz","time":1782175961,"trans_type":"deposit","amount":446790114},{"message":"Pierre Mkz has deposited $723395057","title":"Personal Account / ETK100KY","trans_id":"2cc6894d-3a8e-40e5-8197-2d6a5759376a","issuer":"Pierre Mkz","receiver":"Pierre Mkz","time":1782175953,"trans_type":"deposit","amount":723395057},{"message":"Pierre Mkz has deposited $7745935700","title":"Personal Account / ETK100KY","trans_id":"85074e54-5f9d-4f91-9a31-215b60c2a20d","issuer":"Pierre Mkz","receiver":"Pierre Mkz","time":1782175875,"trans_type":"deposit","amount":7745935700}]');

-- Structure for `player_vehicles`
DROP TABLE IF EXISTS `player_vehicles`;
CREATE TABLE `player_vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `license` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `citizenid` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicle` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hash` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mods` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `plate` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fakeplate` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `garage` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fuel` int(11) DEFAULT 100,
  `engine` float DEFAULT 1000,
  `body` float DEFAULT 1000,
  `state` int(11) DEFAULT 1,
  `depotprice` int(11) NOT NULL DEFAULT 0,
  `drivingdistance` int(50) DEFAULT NULL,
  `status` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coords` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `glovebox` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trunk` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mileage` float NOT NULL DEFAULT 0,
  `balance` int(11) NOT NULL DEFAULT 0,
  `paymentamount` int(11) NOT NULL DEFAULT 0,
  `paymentsleft` int(11) NOT NULL DEFAULT 0,
  `financetime` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `plate` (`plate`),
  UNIQUE KEY `UK_playervehicles_plate` (`plate`),
  KEY `FK_playervehicles_players` (`citizenid`),
  CONSTRAINT `FK_playervehicles_players` FOREIGN KEY (`citizenid`) REFERENCES `players` (`citizenid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `player_vehicles_ibfk_1` FOREIGN KEY (`citizenid`) REFERENCES `players` (`citizenid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `player_vehicles`
INSERT INTO `player_vehicles` (`id`, `license`, `citizenid`, `vehicle`, `hash`, `mods`, `plate`, `fakeplate`, `garage`, `fuel`, `engine`, `body`, `state`, `depotprice`, `drivingdistance`, `status`, `coords`, `glovebox`, `trunk`, `mileage`, `balance`, `paymentamount`, `paymentsleft`, `financetime`) VALUES
(1, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'bobcatxl', '1069929536', '{"modWindows":-1,"neonEnabled":[false,false,false,false],"windows":[4,5],"modRoofLivery":-1,"modLightbar":-1,"modHydraulics":true,"pearlescentColor":4,"modStruts":-1,"wheelSize":0.83499997854232,"modBackWheels":-1,"modAPlate":-1,"modTrunk":-1,"modOrnaments":-1,"modLivery":-1,"modShifterLeavers":-1,"modEngineBlock":-1,"wheels":3,"modEngine":3,"modDoorR":-1,"modRoof":-1,"driftTyres":false,"modArmor":2,"modSteeringWheel":-1,"modPlateHolder":-1,"dashboardColor":0,"modGrille":-1,"modFrontWheels":4,"modCustomTiresR":false,"color1":2,"modXenon":false,"modTrimB":-1,"doors":[],"modTrimA":-1,"tankHealth":997,"plateIndex":3,"paintType1":7,"modSideSkirt":-1,"dirtLevel":0,"modSeats":-1,"extras":{"1":1,"12":1,"10":0,"11":1},"wheelColor":156,"windowTint":-1,"tyres":[],"modRightFender":-1,"modArchCover":-1,"modSubwoofer":-1,"modDial":-1,"modFrame":-1,"modHorns":4,"modTank":-1,"livery":-1,"bodyHealth":951,"modSpeakers":-1,"neonColor":[255,0,255],"wheelWidth":0.49799796938896,"modHydrolic":-1,"color2":2,"modSpoilers":-1,"modTurbo":true,"lockState":2,"modVanityPlate":-1,"modNitrous":-1,"paintType2":7,"fuelLevel":49,"engineHealth":900,"xenonColor":255,"modExhaust":-1,"modDashboard":-1,"interiorColor":0,"modCustomTiresF":true,"modAerials":-1,"modFrontBumper":-1,"modHood":-1,"model":1069929536,"modDoorSpeaker":-1,"oilLevel":5,"plate":"69LHM955","modSmokeEnabled":false,"modBrakes":-1,"bulletProofTyres":true,"modTransmission":-1,"modRearBumper":-1,"modAirFilter":-1,"modSuspension":3,"tyreSmokeColor":[255,255,255],"modFender":-1}', '69LHM955', NULL, 'motelgarage', 49, 900, 951, 0, 1174, NULL, NULL, NULL, NULL, NULL, 0.0149508, 0, 0, 0, 0),
(2, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'sultanrs', '-295689028', '{"modFender":-1,"modVanityPlate":-1,"modGrille":-1,"modFrontWheels":-1,"modAerials":-1,"modHorns":-1,"neonEnabled":[false,false,false,false],"neonColor":[255,0,255],"modSpoilers":-1,"plateIndex":0,"modLivery":-1,"modSteeringWheel":-1,"dashboardColor":134,"modSuspension":-1,"modEngineBlock":-1,"modExhaust":-1,"bodyHealth":117,"modStruts":-1,"wheelSize":1.0,"modArmor":-1,"modRoof":-1,"modWindows":-1,"modSideSkirt":-1,"extras":[],"modAirFilter":-1,"paintType1":7,"fuelLevel":63,"dirtLevel":4,"doors":[5],"modHood":-1,"model":-295689028,"modRoofLivery":-1,"xenonColor":255,"modDial":-1,"modXenon":false,"tyres":[],"tankHealth":999,"modLightbar":-1,"interiorColor":31,"modOrnaments":-1,"modEngine":-1,"driftTyres":false,"modRearBumper":-1,"modSmokeEnabled":false,"modShifterLeavers":-1,"wheels":0,"modFrontBumper":-1,"modBrakes":-1,"modTurbo":false,"modTrunk":-1,"modTank":-1,"livery":-1,"modAPlate":-1,"engineHealth":956,"tyreSmokeColor":[255,255,255],"modSeats":-1,"lockState":2,"modBackWheels":-1,"modArchCover":-1,"modRightFender":-1,"modHydrolic":-1,"modNitrous":-1,"color1":64,"paintType2":7,"plate":"21CGX646","bulletProofTyres":true,"modSpeakers":-1,"modTransmission":-1,"wheelColor":158,"modSubwoofer":-1,"modTrimA":-1,"modDoorSpeaker":-1,"pearlescentColor":70,"windows":[4,5,7],"modDashboard":-1,"modFrame":-1,"oilLevel":5,"windowTint":-1,"modDoorR":-1,"modHydraulics":false,"color2":64,"modTrimB":-1,"modPlateHolder":-1,"wheelWidth":1.0,"modCustomTiresR":false,"modCustomTiresF":false}', '21CGX646', NULL, 'motelgarage', 63, 956, 117, 0, 1644, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0),
(3, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'bobcatxl', '1069929536', '{"modDoorSpeaker":-1,"modSuspension":-1,"modAPlate":-1,"modNitrous":-1,"modFrontBumper":-1,"modKit49":-1,"windows":[4,5],"modFrontWheels":-1,"tireBurstCompletely":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"modTrimB":-1,"modDashboard":-1,"modWindows":-1,"modSteeringWheel":-1,"modHydrolic":-1,"modKit47":-1,"modGrille":-1,"modRoofLivery":-1,"oilLevel":5,"modBackWheels":-1,"bodyHealth":1000,"xenonColor":255,"extras":{"1":0,"12":1,"10":1,"11":1},"lockState":1,"wheels":3,"modEngineBlock":-1,"dashboardColor":0,"modLightbar":-1,"modRoof":-1,"bulletProofTyres":true,"modHorns":-1,"modKit19":-1,"paintType2":0,"modRearBumper":-1,"modSeats":-1,"plateIndex":3,"modSpoilers":-1,"doors":[],"windowStatus":{"1":true,"2":true,"3":true,"4":false,"5":false,"6":true,"7":true,"0":true},"modCustomTiresR":false,"color1":1,"doorStatus":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"modKit21":false,"modTrimA":-1,"livery":-1,"modSubwoofer":-1,"windowTint":-1,"modHydraulics":false,"model":1069929536,"modExhaust":-1,"modArmor":-1,"tyreSmokeColor":[255,255,255],"modTank":-1,"wheelSize":0.0,"modAerials":-1,"modLivery":-1,"modSpeakers":-1,"modSideSkirt":-1,"liveryRoof":-1,"wheelColor":156,"neonEnabled":[false,false,false,false],"neonColor":[255,0,255],"tankHealth":1000,"tireBurstState":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"modStruts":-1,"paintType1":0,"modShifterLeavers":-1,"modFrame":-1,"pearlescentColor":4,"modBrakes":-1,"interiorColor":0,"modHood":-1,"modPlateHolder":-1,"color2":1,"modRightFender":-1,"headlightColor":255,"modCustomTiresF":false,"fuelLevel":65,"engineHealth":1000,"modFender":-1,"modDial":-1,"modVanityPlate":-1,"tyres":[],"modTransmission":-1,"driftTyres":false,"plate":"47GTR009","dirtLevel":0,"modXenon":false,"modTrunk":-1,"modEngine":-1,"modKit17":-1,"wheelWidth":0.0,"modOrnaments":-1,"modSmokeEnabled":false,"modDoorR":-1,"modAirFilter":-1,"tireHealth":{"1":1000.0,"2":1000.0,"3":1000.0,"0":1000.0},"modArchCover":-1,"modTurbo":false}', '47GTR009', NULL, NULL, 100, 1000, 1000, 0, 1174, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0),
(6, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'sultanrs', '-295689028', '{"doors":[],"modTrunk":-1,"modHood":3,"modShifterLeavers":-1,"fuelLevel":45,"modSeats":1,"modAPlate":-1,"neonEnabled":[false,false,false,false],"tankHealth":1000,"modRightFender":-1,"modDoorSpeaker":1,"paintType1":7,"interiorColor":31,"dirtLevel":0,"modRearBumper":1,"color1":64,"modStruts":4,"modFrontBumper":3,"modArmor":1,"modOrnaments":1,"plate":"48DEQ796","modTank":-1,"wheelWidth":0.5913336277008,"modSmokeEnabled":false,"modHydraulics":true,"livery":-1,"wheelColor":158,"bodyHealth":878,"xenonColor":255,"modSubwoofer":-1,"modSideSkirt":-1,"modHydrolic":-1,"modVanityPlate":-1,"modNitrous":-1,"modSuspension":-1,"modDashboard":3,"modTurbo":true,"modFrame":1,"lockState":2,"modRoofLivery":-1,"tyreSmokeColor":[255,255,255],"bulletProofTyres":true,"modBrakes":2,"modTrimB":-1,"modGrille":1,"modPlateHolder":-1,"neonColor":[255,0,255],"windows":[4,5],"modExhaust":3,"modCustomTiresF":true,"pearlescentColor":70,"modTrimA":-1,"modEngineBlock":1,"wheels":0,"modAerials":1,"modRoof":2,"driftTyres":false,"modSpoilers":-1,"modDial":4,"modBackWheels":-1,"modHorns":3,"modLivery":-1,"tyres":[],"modEngine":2,"modLightbar":-1,"color2":64,"modWindows":-1,"modAirFilter":1,"modArchCover":4,"dashboardColor":134,"wheelSize":0.64839601516723,"modSpeakers":-1,"engineHealth":945,"plateIndex":0,"modXenon":false,"model":-295689028,"modSteeringWheel":1,"modDoorR":-1,"modTransmission":-1,"oilLevel":5,"modFender":1,"paintType2":7,"extras":[],"modCustomTiresR":false,"modFrontWheels":4,"windowTint":-1}', '48DEQ796', NULL, 'pillboxgarage', 45, 945, 878, 0, 1644, NULL, NULL, NULL, '[{"name":"carkey_permanent","metadata":{"plate":"48DEQ796","sound":"tranca_2","motor":0,"barcode":"582232VYO848095","code":"582232VYO848095","proprietario":"Pierre Mkz","distance":10,"modelo":"sultanrs","label":"Modelo: sultanrs\\nPlaca: 48DEQ796\\nProprietario: Pierre Mkz\\nSerial: 582232VYO848095"},"count":1,"slot":1},{"name":"carkey_permanent","metadata":{"modelo":"sultanrs","sound":"tranca_2","motor":0,"barcode":"582232VYO848095","code":"582232VYO848095","plate":"48DEQ796","distance":30,"proprietario":"Pierre Mkz","label":"Modelo: sultanrs\\nPlaca: 48DEQ796\\nProprietario: Pierre Mkz\\nSerial: 582232VYO848095"},"count":1,"slot":2},{"name":"carkey_permanent","metadata":{"barcode":"582232VYO848095","code":"582232VYO848095","plate":"48DEQ796","modelo":"sultanrs","proprietario":"Pierre Mkz","label":"Modelo: sultanrs\\nPlaca: 48DEQ796\\nProprietario: Pierre Mkz\\nSerial: 582232VYO848095"},"count":1,"slot":6},{"name":"carkey_permanent","metadata":{"modelo":"sultanrs","sound":"tranca_2","motor":0,"barcode":"582232VYO848095","code":"582232VYO848095","plate":"48DEQ796","distance":30,"proprietario":"Pierre Mkz","label":"Modelo: sultanrs\\nPlaca: 48DEQ796\\nProprietario: Pierre Mkz\\nSerial: 582232VYO848095"},"count":1,"slot":7},{"name":"carkey_permanent","metadata":{"modelo":"sultanrs","sound":"tranca_2","motor":0,"barcode":"582232VYO848095","code":"582232VYO848095","plate":"48DEQ796","distance":30,"proprietario":"Pierre Mkz","label":"Modelo: sultanrs\\nPlaca: 48DEQ796\\nProprietario: Pierre Mkz\\nSerial: 582232VYO848095"},"count":1,"slot":11}]', NULL, 10.6146, 0, 0, 0, 0),
(7, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'sultanrs', '-295689028', '{"wheels":0,"modEngineBlock":1,"modXenon":false,"modSubwoofer":-1,"modPlateHolder":-1,"plateIndex":0,"modSmokeEnabled":false,"wheelColor":158,"fuelLevel":94,"tyreSmokeColor":[255,255,255],"dashboardColor":134,"wheelSize":0.64839601516723,"modVanityPlate":-1,"modStruts":1,"modLightbar":-1,"xenonColor":255,"modBackWheels":-1,"modExhaust":1,"modHydrolic":-1,"modFrontWheels":4,"model":-295689028,"tankHealth":1000,"modTrimB":1,"modSteeringWheel":2,"paintType2":7,"modCustomTiresR":false,"modTrimA":-1,"tyres":[],"modArmor":1,"neonColor":[255,0,255],"modBrakes":-1,"color1":64,"modDashboard":4,"lockState":2,"bodyHealth":997,"modSeats":4,"color2":64,"modFrontBumper":1,"modOrnaments":3,"modHood":2,"modNitrous":-1,"modTrunk":-1,"modHorns":4,"windows":[4,5],"modFender":1,"modTransmission":3,"oilLevel":5,"modSpoilers":-1,"modRoof":1,"modArchCover":3,"modTurbo":true,"wheelWidth":0.5913336277008,"modEngine":4,"modTank":-1,"dirtLevel":12,"modSuspension":3,"driftTyres":false,"livery":-1,"modAPlate":-1,"modGrille":2,"modDoorSpeaker":4,"modRoofLivery":-1,"modDoorR":-1,"windowTint":-1,"modShifterLeavers":-1,"bulletProofTyres":true,"modAerials":-1,"modLivery":-1,"modCustomTiresF":true,"pearlescentColor":70,"modRearBumper":3,"neonEnabled":[false,false,false,false],"modRightFender":-1,"extras":[],"doors":[],"engineHealth":1000,"modSideSkirt":3,"interiorColor":31,"modWindows":-1,"modSpeakers":-1,"modHydraulics":true,"modDial":1,"paintType1":7,"modAirFilter":1,"modFrame":1,"plate":"20MKG778"}', '20MKG778', NULL, 'shoreparking', 94, 1000, 997, 1, 1644, NULL, NULL, NULL, '[{"slot":1,"count":1,"name":"arts_box_asq"},{"slot":2,"count":1,"name":"arts_box_kic"},{"slot":3,"count":4,"name":"at_suppressor_heavy"},{"slot":4,"count":5,"name":"at_clip_extended_pistol"},{"slot":5,"count":4,"name":"at_flashlight"},{"slot":6,"count":1,"name":"arts_sele_asd"},{"slot":7,"count":5,"name":"at_muzzle_heavy"},{"slot":8,"count":5,"name":"at_muzzle_squared"},{"slot":9,"count":4,"name":"at_clip_extended_rifle"},{"slot":10,"count":5,"name":"at_muzzle_precision"},{"slot":11,"count":1,"name":"arts_box_asq"}]', NULL, 38.347, 0, 0, 0, 0),
(8, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'jester4', '-1582061455', '{"modDoorSpeaker":3,"modFrontWheels":3,"modBrakes":1,"modRoof":1,"interiorColor":27,"modXenon":false,"xenonColor":255,"wheelSize":0.69999998807907,"fuelLevel":7,"modStruts":3,"color1":20,"modTank":2,"dashboardColor":156,"modSubwoofer":-1,"wheels":1,"modFrontBumper":2,"modArmor":1,"modArchCover":1,"modAerials":-1,"modCustomTiresR":false,"modLightbar":-1,"engineHealth":992,"neonColor":[255,0,255],"dirtLevel":3,"tyres":[],"windows":[4,5],"modHydrolic":-1,"paintType2":7,"extras":[],"modRearBumper":3,"model":-1582061455,"doors":[],"modTrunk":-1,"color2":36,"modHydraulics":true,"modPlateHolder":-1,"modSteeringWheel":3,"modAPlate":-1,"modSideSkirt":3,"modRightFender":2,"windowTint":-1,"modLivery":-1,"modDial":-1,"modDoorR":-1,"paintType1":7,"bodyHealth":999,"modFrame":2,"modCustomTiresF":true,"modExhaust":3,"modBackWheels":-1,"bulletProofTyres":true,"modDashboard":1,"modWindows":-1,"modSpoilers":-1,"modEngineBlock":1,"plate":"68LEF814","modHorns":1,"modTransmission":-1,"modSeats":2,"modTrimA":2,"modHood":4,"neonEnabled":[false,false,false,false],"wheelColor":134,"modSpeakers":-1,"modNitrous":-1,"wheelWidth":0.59616547822952,"modEngine":2,"pearlescentColor":5,"lockState":2,"modFender":1,"modSmokeEnabled":false,"modShifterLeavers":-1,"livery":-1,"modVanityPlate":-1,"driftTyres":false,"modTrimB":1,"oilLevel":5,"plateIndex":0,"modOrnaments":-1,"modTurbo":true,"modGrille":2,"modSuspension":-1,"tankHealth":1000,"modAirFilter":4,"tyreSmokeColor":[255,255,255],"modRoofLivery":-1}', '68LEF814', NULL, 'motelgarage', 7, 992, 999, 0, 1598, NULL, NULL, NULL, NULL, NULL, 87.0003, 0, 0, 0, 0),
(10, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'huntley', '486987393', '{"windowTint":-1,"modDoorSpeaker":-1,"modCustomTiresR":false,"modSuspension":1,"modRoof":-1,"modStruts":-1,"wheelSize":0.81300002336502,"livery":-1,"wheels":3,"modArmor":4,"tankHealth":1000,"wheelColor":156,"modTurbo":true,"modFrontBumper":-1,"modRightFender":-1,"modHydraulics":true,"modFrontWheels":1,"tyreSmokeColor":[255,255,255],"bodyHealth":1000,"modPlateHolder":-1,"xenonColor":255,"oilLevel":5,"modSpoilers":-1,"modLightbar":-1,"modWindows":-1,"bulletProofTyres":true,"extras":{"12":0,"10":1,"11":1},"pearlescentColor":111,"windows":[4,5],"modFrame":-1,"lockState":2,"plate":"68QQL725","modGrille":-1,"neonEnabled":[false,false,false,false],"modBackWheels":-1,"model":486987393,"fuelLevel":65,"dashboardColor":0,"plateIndex":0,"modExhaust":3,"modFender":-1,"modShifterLeavers":-1,"engineHealth":1000,"modDoorR":-1,"modAirFilter":-1,"modAerials":-1,"tyres":[],"modDial":-1,"dirtLevel":5,"interiorColor":0,"modDashboard":-1,"modRoofLivery":-1,"modEngine":3,"modHood":-1,"modVanityPlate":-1,"modSpeakers":-1,"modSeats":-1,"modSmokeEnabled":false,"modSubwoofer":-1,"modHorns":3,"modSideSkirt":-1,"paintType2":7,"modCustomTiresF":true,"modRearBumper":-1,"modHydrolic":-1,"neonColor":[255,0,255],"wheelWidth":0.61479747295379,"modTrimA":-1,"modLivery":-1,"modTransmission":-1,"modOrnaments":-1,"modBrakes":-1,"modTank":-1,"modEngineBlock":-1,"modTrunk":-1,"color2":4,"modXenon":false,"doors":[],"modTrimB":-1,"paintType1":7,"color1":4,"modArchCover":-1,"modSteeringWheel":-1,"modAPlate":-1,"driftTyres":false,"modNitrous":-1}', '68QQL725', NULL, 'pillboxgarage', 65, 1000, 1000, 0, 1497, NULL, NULL, NULL, NULL, NULL, 0.0314246, 0, 0, 0, 0),
(11, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'jester4', '-1582061455', '{"modOrnaments":-1,"modSideSkirt":4,"bulletProofTyres":true,"modFrame":3,"modRoofLivery":-1,"wheelWidth":0.59616547822952,"modHydraulics":true,"modPlateHolder":-1,"plate":"27DML069","modDoorR":-1,"windows":[4,5],"neonColor":[255,0,255],"fuelLevel":50,"modTurbo":true,"dashboardColor":156,"modHorns":4,"modNitrous":-1,"modArmor":3,"paintType2":7,"modBackWheels":-1,"modWindows":-1,"color2":36,"modFrontBumper":2,"modTrimA":3,"modEngine":-1,"livery":-1,"modXenon":false,"modSteeringWheel":4,"modSeats":3,"pearlescentColor":5,"engineHealth":836,"driftTyres":false,"modAerials":-1,"modArchCover":1,"modBrakes":1,"bodyHealth":991,"lockState":2,"neonEnabled":[false,false,false,false],"oilLevel":5,"modTransmission":-1,"plateIndex":0,"modShifterLeavers":-1,"paintType1":7,"modTrimB":-1,"modAirFilter":3,"modCustomTiresF":true,"interiorColor":27,"modFrontWheels":1,"modLightbar":-1,"modRearBumper":3,"doors":[],"extras":[],"modFender":-1,"tyreSmokeColor":[255,255,255],"modDashboard":3,"modStruts":1,"modEngineBlock":3,"modSmokeEnabled":false,"modVanityPlate":1,"modExhaust":4,"tankHealth":999,"model":-1582061455,"modAPlate":-1,"windowTint":-1,"wheelSize":0.69999998807907,"modSubwoofer":-1,"modRightFender":3,"modHood":4,"modDial":2,"modSpoilers":-1,"xenonColor":255,"tyres":[],"modRoof":3,"modCustomTiresR":false,"modDoorSpeaker":3,"modTank":1,"modTrunk":-1,"modSpeakers":-1,"dirtLevel":15,"modSuspension":-1,"modLivery":-1,"wheels":1,"modGrille":2,"wheelColor":134,"color1":20,"modHydrolic":-1}', '27DML069', NULL, 'pillboxgarage', 50, 836, 991, 0, 1598, NULL, NULL, NULL, '[{"name":"carkey_permanent","count":1,"metadata":{"label":"Modelo: jester4\\nPlaca: 27DML069\\nProprietario: Pierre Mkz\\nSerial: 432706XNH465765","barcode":"432706XNH465765","sound":"tranca_1","plate":"27DML069","proprietario":"Pierre Mkz","motor":0,"modelo":"jester4","distance":5,"code":"432706XNH465765"},"slot":1},{"name":"carkey_copy","count":1,"metadata":{"plate":"27DML069","label":"Modelo: jester4\\nPlaca: 27DML069\\nProprietario: Pierre Mkz\\nSerial: 268451KKS985892","proprietario":"Pierre Mkz","modelo":"jester4","barcode":"268451KKS985892","code":"268451KKS985892"},"slot":6}]', NULL, 8.08693, 0, 0, 0, 0),
(16, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', '240sx', '-2111719615', '{"windowTint":-1,"modLivery":-1,"modFrontWheels":-1,"wheelWidth":1.0,"wheels":0,"modFender":-1,"modFrontBumper":-1,"engineHealth":1000,"modSideSkirt":-1,"livery":0,"modPlateHolder":-1,"extras":[],"tankHealth":1000,"modBrakes":-1,"paintType2":7,"model":-2111719615,"color1":0,"doors":[],"modEngine":-1,"neonEnabled":[false,false,false,false],"modStruts":-1,"modGrille":-1,"modRearBumper":-1,"modHydraulics":false,"modRightFender":-1,"modEngineBlock":-1,"modTrimB":-1,"modVanityPlate":-1,"modSubwoofer":-1,"modXenon":false,"neonColor":[255,0,255],"driftTyres":false,"fuelLevel":99,"modArchCover":-1,"wheelSize":1.0,"modOrnaments":-1,"modLightbar":-1,"modSteeringWheel":-1,"modDial":-1,"modTank":-1,"dashboardColor":0,"modDashboard":-1,"paintType1":7,"bulletProofTyres":true,"pearlescentColor":111,"modShifterLeavers":-1,"modAPlate":-1,"modArmor":-1,"xenonColor":255,"modAirFilter":-1,"modRoof":-1,"modCustomTiresF":false,"modDoorSpeaker":-1,"modAerials":-1,"modTrunk":-1,"modBackWheels":-1,"modSmokeEnabled":false,"bodyHealth":998,"oilLevel":5,"modTurbo":false,"modSpoilers":-1,"modExhaust":-1,"plateIndex":0,"modHydrolic":-1,"plate":"7JQ835DD","wheelColor":156,"modHorns":-1,"modDoorR":-1,"tyreSmokeColor":[255,255,255],"modWindows":-1,"modSeats":-1,"modTransmission":-1,"lockState":2,"modSpeakers":-1,"color2":0,"modCustomTiresR":false,"dirtLevel":0,"windows":[4,5],"tyres":[],"modTrimA":-1,"modNitrous":-1,"modRoofLivery":-1,"modSuspension":-1,"modFrame":-1,"interiorColor":0,"modHood":-1}', '7JQ835DD', NULL, 'pillboxgarage', 99, 1000, 998, 1, 1450, NULL, NULL, NULL, '[{"metadata":{"label":"Modelo: 240sx\\nPlaca: 7JQ835DD\\nProprietario: Pierre Mkz\\nSerial: 147823FAV946792","plate":"7JQ835DD","barcode":"147823FAV946792","modelo":"240sx","proprietario":"Pierre Mkz","code":"147823FAV946792"},"slot":1,"name":"carkey_permanent","count":1},{"metadata":{"label":"Modelo: 240sx\\nPlaca: 7JQ835DD\\nProprietario: Pierre Mkz\\nSerial: 147823FAV946792","modelo":"240sx","code":"147823FAV946792","proprietario":"Pierre Mkz","distance":5,"plate":"7JQ835DD","barcode":"147823FAV946792","motor":0,"sound":"tranca_1"},"slot":6,"name":"carkey_permanent","count":1}]', NULL, 1.73538, 0, 0, 0, 0),
(17, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', '240sx', '-2111719615', '{"modEngineBlock":-1,"modTransmission":1,"dirtLevel":15,"interiorColor":0,"bodyHealth":985,"engineHealth":1000,"modStruts":-1,"modOrnaments":-1,"bulletProofTyres":true,"modDoorR":-1,"modLightbar":-1,"dashboardColor":0,"modRoof":-1,"modCustomTiresF":true,"modExhaust":-1,"doors":[],"wheelColor":156,"modBrakes":-1,"modTrunk":-1,"color2":0,"xenonColor":255,"modXenon":false,"plateIndex":0,"modAirFilter":-1,"oilLevel":5,"lockState":2,"modSideSkirt":-1,"modRearBumper":-1,"tyreSmokeColor":[255,255,255],"modVanityPlate":-1,"modTrimA":-1,"wheelSize":0.66928803920745,"windows":[4,5,6],"modTrimB":-1,"modSubwoofer":-1,"fuelLevel":42,"driftTyres":false,"modHydrolic":-1,"modDoorSpeaker":-1,"paintType1":7,"modCustomTiresR":false,"plate":"9TT664RY","extras":[],"modFrontWheels":2,"modRoofLivery":-1,"pearlescentColor":111,"modDashboard":-1,"modFender":-1,"neonColor":[255,0,255],"modSteeringWheel":-1,"modWindows":-1,"wheels":0,"modEngine":3,"modAPlate":-1,"modDial":-1,"modArmor":4,"modShifterLeavers":-1,"modSuspension":1,"modGrille":-1,"tyres":[],"modHorns":3,"modAerials":-1,"tankHealth":997,"modFrame":-1,"modFrontBumper":-1,"modHydraulics":true,"paintType2":7,"windowTint":-1,"wheelWidth":0.59900903701782,"modArchCover":-1,"modSeats":-1,"model":-2111719615,"modBackWheels":-1,"modLivery":-1,"modRightFender":-1,"livery":1,"modNitrous":-1,"modTank":-1,"modSmokeEnabled":false,"modPlateHolder":-1,"modSpoilers":-1,"neonEnabled":[false,false,false,false],"modSpeakers":-1,"color1":0,"modHood":-1,"modTurbo":false}', '9TT664RY', NULL, 'pillboxgarage', 42, 1000, 985, 0, 1450, NULL, NULL, NULL, NULL, NULL, 132.548, 0, 0, 0, 0),
(18, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', '240sx', '-2111719615', '{"xenonColor":255,"modOrnaments":-1,"wheelSize":1.0,"modVanityPlate":-1,"modEngineBlock":-1,"modTrunk":-1,"modBackWheels":-1,"modTrimA":-1,"modSpoilers":-1,"neonEnabled":[false,false,false,false],"modRearBumper":-1,"bodyHealth":985,"modArchCover":-1,"modFrontWheels":-1,"modFrame":-1,"windowTint":-1,"modAPlate":-1,"modSubwoofer":-1,"driftTyres":false,"modGrille":-1,"modRoofLivery":-1,"modShifterLeavers":-1,"modXenon":false,"modCustomTiresR":false,"paintType2":7,"modWindows":-1,"modDial":-1,"modFender":-1,"color2":0,"engineHealth":713,"plateIndex":0,"modHydrolic":-1,"modHorns":-1,"wheelWidth":1.0,"modTransmission":-1,"modExhaust":-1,"modSeats":-1,"tankHealth":999,"oilLevel":5,"pearlescentColor":111,"model":-2111719615,"modTrimB":-1,"modHood":-1,"modNitrous":-1,"modAirFilter":-1,"modCustomTiresF":false,"modEngine":-1,"wheels":0,"modSuspension":-1,"lockState":2,"modSpeakers":-1,"modPlateHolder":-1,"modTurbo":false,"modRightFender":-1,"modLivery":-1,"modSteeringWheel":-1,"modLightbar":-1,"color1":0,"extras":[],"dashboardColor":0,"modDashboard":-1,"wheelColor":156,"neonColor":[255,0,255],"modBrakes":-1,"modStruts":-1,"modDoorR":-1,"fuelLevel":96,"tyreSmokeColor":[255,255,255],"modSideSkirt":-1,"modSmokeEnabled":false,"livery":0,"modFrontBumper":-1,"modTank":-1,"paintType1":7,"modDoorSpeaker":-1,"windows":[4,5,6],"doors":[],"bulletProofTyres":true,"modRoof":-1,"modHydraulics":false,"modArmor":-1,"tyres":[],"interiorColor":0,"dirtLevel":0,"plate":"1PB999YE","modAerials":-1}', '1PB999YE', NULL, 'pillboxgarage', 96, 713, 985, 0, 1450, NULL, NULL, NULL, NULL, NULL, 1.29415, 0, 0, 0, 0),
(45, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', '350z', '147177933', '{}', '6QV692IR', NULL, NULL, 100, 1000, 1000, 1, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0),
(47, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'supragr', '1373996428', '{"modDoorSpeaker":-1,"modRoof":-1,"modAPlate":-1,"tankHealth":1000.0592475178704,"dirtLevel":0.0,"dashboardColor":0,"modTrimB":-1,"plateIndex":0,"modAirFilter":-1,"model":1373996428,"modEngine":-1,"plate":"8GH209YL","modXenon":false,"modFrontWheels":-1,"modTurbo":false,"xenonColor":255,"interiorColor":0,"engineHealth":1000.0592475178704,"modSmokeEnabled":false,"wheels":0,"windowTint":-1,"wheelColor":156,"modFender":-1,"color2":0,"modSpeakers":-1,"bodyHealth":1000.0592475178704,"modFrame":-1,"modPlateHolder":-1,"neonColor":[255,0,255],"modRightFender":-1,"modStruts":-1,"modTrimA":-1,"modSuspension":-1,"modLivery":0,"modTrunk":-1,"color1":0,"modWindows":-1,"modRearBumper":-1,"modSideSkirt":-1,"modSteeringWheel":-1,"modTank":-1,"pearlescentColor":111,"extras":[false,false,false,false,false,false,false,false,false,false,false,false],"modAerials":-1,"modArchCover":-1,"modEngineBlock":-1,"modArmor":-1,"modBrakes":-1,"modShifterLeavers":-1,"modSeats":-1,"modFrontBumper":-1,"modDial":-1,"modDashboard":-1,"modOrnaments":-1,"modBackWheels":-1,"fuelLevel":100.08535757525947,"modVanityPlate":-1,"modCustomTiresR":false,"modCustomTiresF":false,"modHorns":-1,"modHydrolic":-1,"modTransmission":-1,"modHood":-1,"modSpoilers":-1,"modGrille":-1,"modExhaust":-1,"tyreSmokeColor":[255,255,255],"neonEnabled":[false,false,false,false]}', '8GH209YL', NULL, 'pillboxgarage', 100, 1000, 1000, 0, 1450, NULL, NULL, NULL, NULL, NULL, 15.019, 0, 0, 0, 0),
(49, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', '350z', '147177933', '{"color2":0,"engineHealth":1000,"modXenon":false,"modPlateHolder":-1,"modSeats":-1,"modStruts":-1,"plateIndex":0,"modCustomTiresR":false,"bodyHealth":967,"dirtLevel":0,"neonEnabled":[false,false,false,false],"plate":"5GP253BF","model":147177933,"pearlescentColor":111,"modDashboard":-1,"modEngineBlock":-1,"modHydraulics":false,"modTank":-1,"paintType1":7,"tyreSmokeColor":[255,255,255],"modRoofLivery":-1,"modLivery":-1,"modDoorSpeaker":-1,"modHood":-1,"modSideSkirt":-1,"modFrontBumper":-1,"interiorColor":0,"modSteeringWheel":-1,"windowTint":-1,"modDoorR":-1,"modArmor":-1,"tyres":[],"oilLevel":5,"lockState":2,"modBrakes":-1,"modFrontWheels":-1,"modNitrous":-1,"modHydrolic":-1,"modVanityPlate":-1,"color1":0,"fuelLevel":65,"bulletProofTyres":true,"driftTyres":false,"modSpeakers":-1,"modFender":-1,"xenonColor":255,"livery":1,"modTrimA":-1,"modTrunk":-1,"modSuspension":-1,"modTransmission":-1,"dashboardColor":0,"modShifterLeavers":-1,"modOrnaments":-1,"modRoof":-1,"modEngine":-1,"modSubwoofer":-1,"tankHealth":989,"modCustomTiresF":false,"modRightFender":-1,"modWindows":-1,"modFrame":-1,"modSpoilers":-1,"doors":[],"modAirFilter":-1,"wheels":0,"wheelSize":1.0,"modGrille":-1,"modHorns":-1,"modAerials":-1,"modBackWheels":-1,"neonColor":[255,0,255],"wheelWidth":1.0,"windows":[4,5],"modLightbar":-1,"paintType2":7,"modArchCover":-1,"modAPlate":-1,"modTurbo":false,"wheelColor":156,"modExhaust":-1,"modRearBumper":-1,"modTrimB":-1,"extras":[],"modDial":-1,"modSmokeEnabled":false}', '5GP253BF', NULL, 'pillboxgarage', 65, 1000, 967, 0, 1450, NULL, NULL, NULL, NULL, NULL, 0.020866, 0, 0, 0, 0),
(50, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'vacca', '338562499', '{"modEngineBlock":-1,"modTransmission":-1,"dirtLevel":3,"interiorColor":0,"bodyHealth":895,"engineHealth":1000,"modStruts":-1,"modOrnaments":-1,"bulletProofTyres":true,"modDoorR":-1,"modLightbar":-1,"dashboardColor":0,"modRoof":-1,"modCustomTiresF":true,"modExhaust":-1,"doors":[],"wheelColor":0,"modBrakes":2,"modTrunk":-1,"color2":27,"xenonColor":255,"modXenon":false,"plateIndex":4,"modAirFilter":-1,"oilLevel":5,"lockState":2,"modSideSkirt":-1,"modRearBumper":-1,"tyreSmokeColor":[255,255,255],"modVanityPlate":-1,"modTrimA":-1,"wheelSize":0.76068097352981,"windows":[2,3,4,5,6,7],"modTrimB":-1,"modSubwoofer":-1,"fuelLevel":57,"driftTyres":false,"modHydrolic":-1,"modDoorSpeaker":-1,"paintType1":7,"modCustomTiresR":false,"plate":"06QZC366","extras":[],"modFrontWheels":4,"modRoofLivery":-1,"pearlescentColor":0,"modDashboard":-1,"modFender":-1,"neonColor":[255,0,255],"modSteeringWheel":-1,"modWindows":-1,"wheels":7,"modEngine":1,"modAPlate":-1,"modDial":-1,"modArmor":2,"modShifterLeavers":-1,"modSuspension":3,"modGrille":-1,"tyres":[],"modHorns":4,"modAerials":-1,"tankHealth":989,"modFrame":-1,"modFrontBumper":-1,"modHydraulics":true,"paintType2":7,"windowTint":-1,"wheelWidth":0.62755304574966,"modArchCover":-1,"modSeats":-1,"model":338562499,"modBackWheels":-1,"modLivery":-1,"modRightFender":-1,"livery":-1,"modNitrous":-1,"modTank":-1,"modSmokeEnabled":false,"modPlateHolder":-1,"modSpoilers":-1,"neonEnabled":[false,false,false,false],"modSpeakers":-1,"color1":27,"modHood":-1,"modTurbo":false}', '06QZC366', NULL, 'pillboxgarage', 57, 1000, 895, 0, 1673, NULL, NULL, NULL, '[{"metadata":{"bottleSize":100,"description":"Shot: 0/100 (0%) | Cor: #AAFF00 | Forca: 25.0","bottlePower":25.0,"flameColor":"#AAFF00","maxShot":100,"cor do nitro":"#AAFF00","item":"nitro6","shot":0,"Shot":"0/100 (0%)","Forca":25.0,"Libras":100,"percent":0},"name":"nitro6","slot":1,"count":6}]', NULL, 1.86387, 0, 0, 0, 0),
(51, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'sultanrs', '-295689028', '{"headlightColor":255,"modKit21":false,"modCustomTiresF":false,"engineHealth":1000,"plateIndex":0,"modOrnaments":-1,"modEngineBlock":-1,"paintType1":0,"modRoofLivery":-1,"windows":[4,5],"modBackWheels":-1,"fuelLevel":50,"lockState":1,"modGrille":-1,"modAPlate":-1,"modSeats":-1,"modLivery":-1,"modSpeakers":-1,"modDashboard":-1,"model":-295689028,"modTransmission":-1,"modAirFilter":-1,"tyreSmokeColor":[255,255,255],"modRoof":-1,"modSideSkirt":-1,"oilLevel":5,"modKit47":-1,"modXenon":false,"modHorns":-1,"modSteeringWheel":-1,"modHydrolic":-1,"modSuspension":-1,"modSubwoofer":-1,"modFrame":-1,"modKit17":-1,"modTrimB":-1,"doors":[],"modTrimA":-1,"windowStatus":{"1":true,"2":true,"3":true,"4":false,"5":false,"6":true,"7":true,"0":true},"modKit49":-1,"tireBurstCompletely":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"wheelWidth":0.0,"modFrontWheels":-1,"modWindows":-1,"modRearBumper":-1,"modStruts":-1,"modHood":-1,"tankHealth":1000,"modDial":-1,"paintType2":0,"color2":64,"modSpoilers":-1,"modRightFender":-1,"tireBurstState":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"modFender":-1,"liveryRoof":-1,"neonColor":[255,0,255],"dashboardColor":134,"modCustomTiresR":false,"pearlescentColor":70,"bodyHealth":1000,"modDoorR":-1,"modEngine":-1,"modVanityPlate":-1,"modTank":-1,"modSmokeEnabled":false,"modExhaust":-1,"modLightbar":-1,"color1":64,"livery":-1,"modTurbo":false,"extras":[],"modKit19":-1,"wheels":0,"modDoorSpeaker":-1,"modBrakes":-1,"driftTyres":false,"wheelColor":158,"windowTint":-1,"modAerials":-1,"interiorColor":31,"modHydraulics":false,"xenonColor":255,"modArmor":-1,"modPlateHolder":-1,"modNitrous":-1,"modFrontBumper":-1,"modShifterLeavers":-1,"tireHealth":{"1":1000.0,"2":1000.0,"3":1000.0,"0":1000.0},"doorStatus":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"modArchCover":-1,"neonEnabled":[false,false,false,false],"tyres":[],"bulletProofTyres":true,"wheelSize":0.0,"plate":"28ALE599","dirtLevel":8,"modTrunk":-1}', '28ALE599', NULL, NULL, 100, 1000, 1000, 0, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0),
(52, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'sultanrs', '-295689028', '{"tireBurstState":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"extras":[],"lockState":1,"modSmokeEnabled":false,"paintType1":0,"modGrille":-1,"modBrakes":-1,"modArmor":-1,"modHood":-1,"modAirFilter":-1,"modRoofLivery":-1,"oilLevel":5,"modDoorR":-1,"tireBurstCompletely":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"modKit19":-1,"modCustomTiresF":false,"tyreSmokeColor":[255,255,255],"modKit21":false,"neonColor":[255,0,255],"modDashboard":-1,"modKit17":-1,"modAerials":-1,"modSideSkirt":-1,"plate":"29DSY486","modOrnaments":-1,"interiorColor":31,"windows":[4,5],"modEngine":-1,"modDoorSpeaker":-1,"wheelWidth":0.0,"modHorns":-1,"driftTyres":false,"modWindows":-1,"color2":64,"headlightColor":255,"modStruts":-1,"modFrontBumper":-1,"tankHealth":1000,"plateIndex":0,"wheelColor":158,"modExhaust":-1,"modRightFender":-1,"modRoof":-1,"modTransmission":-1,"modKit47":-1,"color1":64,"windowStatus":{"1":true,"2":true,"3":true,"4":false,"5":false,"6":true,"7":true,"0":true},"doorStatus":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"modFrame":-1,"modLivery":-1,"modXenon":false,"tireHealth":{"1":1000.0,"2":1000.0,"3":1000.0,"0":1000.0},"bodyHealth":1000,"model":-295689028,"dirtLevel":1,"modFrontWheels":-1,"modDial":-1,"livery":-1,"modCustomTiresR":false,"modHydraulics":false,"modShifterLeavers":-1,"tyres":[],"modSuspension":-1,"windowTint":-1,"modArchCover":-1,"modFender":-1,"fuelLevel":7,"paintType2":0,"wheelSize":0.0,"modHydrolic":-1,"dashboardColor":134,"modBackWheels":-1,"xenonColor":255,"engineHealth":1000,"modNitrous":-1,"modSpeakers":-1,"modVanityPlate":-1,"modTrimB":-1,"modKit49":-1,"modSubwoofer":-1,"modTank":-1,"wheels":0,"modSteeringWheel":-1,"liveryRoof":-1,"modTrunk":-1,"modSpoilers":-1,"modLightbar":-1,"modTrimA":-1,"neonEnabled":[false,false,false,false],"modTurbo":false,"bulletProofTyres":true,"pearlescentColor":70,"modAPlate":-1,"modEngineBlock":-1,"modRearBumper":-1,"modPlateHolder":-1,"modSeats":-1,"doors":[4]}', '29DSY486', NULL, NULL, 100, 1000, 1000, 0, 0, NULL, NULL, NULL, NULL, NULL, 937.9, 0, 0, 0, 0),
(53, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'sultanrs', '-295689028', '{"modDoorR":-1,"modSmokeEnabled":false,"doors":[],"driftTyres":false,"windowTint":-1,"modSeats":-1,"modSpeakers":-1,"modSubwoofer":-1,"modLightbar":-1,"modSpoilers":-1,"windowStatus":{"1":true,"2":true,"3":true,"4":false,"5":false,"6":true,"7":true,"0":true},"color2":64,"dirtLevel":1,"modRoofLivery":-1,"wheelWidth":0.0,"pearlescentColor":70,"modTurbo":false,"fuelLevel":65,"modHydraulics":false,"interiorColor":31,"modEngineBlock":-1,"modCustomTiresR":false,"modTrunk":-1,"modExhaust":-1,"paintType1":0,"modHydrolic":-1,"plate":"08GKD139","modOrnaments":-1,"modShifterLeavers":-1,"modFender":-1,"tireBurstCompletely":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"modHorns":-1,"modKit49":-1,"modCustomTiresF":false,"plateIndex":0,"tyreSmokeColor":[255,255,255],"modTank":-1,"modLivery":-1,"paintType2":0,"modEngine":-1,"lockState":1,"tireBurstState":{"1":false,"2":false,"3":false,"4":false,"5":false,"6":false,"7":false,"0":false},"modPlateHolder":-1,"modDial":-1,"modKit21":false,"modSideSkirt":-1,"engineHealth":1000,"model":-295689028,"modWindows":-1,"liveryRoof":-1,"oilLevel":5,"dashboardColor":134,"extras":[],"livery":-1,"bodyHealth":1000,"modNitrous":-1,"modRoof":-1,"wheelColor":158,"wheelSize":0.0,"headlightColor":255,"modArchCover":-1,"doorStatus":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"tireHealth":{"1":1000.0,"2":1000.0,"3":1000.0,"0":1000.0},"modGrille":-1,"modSteeringWheel":-1,"modKit17":-1,"modFrontBumper":-1,"windows":[4,5],"modTransmission":-1,"modDoorSpeaker":-1,"modAerials":-1,"modStruts":-1,"modTrimA":-1,"modXenon":false,"neonEnabled":[false,false,false,false],"modRightFender":-1,"modHood":-1,"modTrimB":-1,"modKit47":-1,"bulletProofTyres":true,"modDashboard":-1,"xenonColor":255,"modAirFilter":-1,"modRearBumper":-1,"wheels":0,"color1":64,"modFrontWheels":-1,"modBrakes":-1,"modAPlate":-1,"neonColor":[255,0,255],"modArmor":-1,"tankHealth":1000,"modBackWheels":-1,"modSuspension":-1,"modKit19":-1,"tyres":[],"modFrame":-1,"modVanityPlate":-1}', '08GKD139', NULL, NULL, 100, 1000, 1000, 0, 0, NULL, NULL, NULL, NULL, NULL, 286.815, 0, 0, 0, 0),
(54, 'license:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'police2', '-1627000575', '{"modKit47":-1,"modFrame":-1,"modAirFilter":-1,"interiorColor":0,"modHydrolic":-1,"plate":"86HLY251","modKit17":-1,"modFender":-1,"modTank":-1,"tankHealth":1000,"windowStatus":{"1":true,"2":true,"3":true,"4":true,"5":true,"6":true,"7":true,"0":true},"modWindows":-1,"modCustomTiresR":false,"modVanityPlate":-1,"windowTint":-1,"tireBurstState":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"fuelLevel":65,"wheelSize":0.0,"modSeats":-1,"extras":{"1":false,"12":false},"plateIndex":4,"modKit21":-1,"color1":0,"xenonColor":255,"modGrille":-1,"modBackWheels":-1,"modAPlate":-1,"modLivery":-1,"dirtLevel":8,"modFrontWheels":-1,"color2":0,"modExhaust":-1,"wheels":0,"modDashboard":-1,"modSuspension":-1,"modFrontBumper":-1,"modTrunk":-1,"modSpoilers":-1,"wheelWidth":0.0,"oilLevel":5,"modHood":-1,"dashboardColor":0,"modEngineBlock":-1,"modRearBumper":-1,"modSideSkirt":-1,"neonColor":[255,0,255],"modTransmission":-1,"modEngine":-1,"modPlateHolder":-1,"modArmor":-1,"modSmokeEnabled":false,"modOrnaments":-1,"modSpeakers":-1,"modTrimA":-1,"modStruts":-1,"modTurbo":false,"neonEnabled":[false,false,false,false],"modShifterLeavers":-1,"modKit19":-1,"modHorns":-1,"modSteeringWheel":-1,"modDoorSpeaker":-1,"modKit49":-1,"model":-1627000575,"pearlescentColor":0,"engineHealth":1000,"modBrakes":-1,"tireBurstCompletely":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"modDial":-1,"tireHealth":{"1":1000.0,"2":1000.0,"3":1000.0,"0":1000.0},"bodyHealth":1000,"modRightFender":-1,"modAerials":-1,"modRoof":-1,"modArchCover":-1,"modXenon":false,"modTrimB":-1,"modCustomTiresF":false,"tyreSmokeColor":[255,255,255],"liveryRoof":-1,"doorStatus":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"wheelColor":156}', '86HLY251', NULL, 'police', 100, 1000, 1000, 0, 1536, 0, NULL, NULL, NULL, NULL, 1.22589, 0, 0, 0, 0),
(55, 'license:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ETK100KY', 'police', '2046537925', '{"pearlescentColor":0,"modArchCover":-1,"modTransmission":-1,"fuelLevel":65,"liveryRoof":-1,"modTrimA":-1,"modCustomTiresF":false,"tireBurstCompletely":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"color1":0,"tireHealth":{"1":1000.0,"2":1000.0,"3":1000.0,"0":1000.0},"modEngineBlock":-1,"modTrimB":-1,"modExhaust":-1,"modSteeringWheel":-1,"modDial":-1,"modFrontWheels":-1,"model":2046537925,"windowStatus":{"1":true,"2":true,"3":true,"4":false,"5":false,"6":true,"7":true,"0":true},"modDoorSpeaker":-1,"modHydrolic":-1,"windowTint":-1,"modRearBumper":-1,"tireBurstState":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"dashboardColor":0,"modFrontBumper":-1,"color2":0,"modCustomTiresR":false,"tankHealth":1000,"modShifterLeavers":-1,"modBackWheels":-1,"modEngine":-1,"modKit17":-1,"modAirFilter":-1,"modDashboard":-1,"modSideSkirt":-1,"modGrille":-1,"modTank":-1,"modKit19":-1,"doorStatus":{"1":false,"2":false,"3":false,"4":false,"5":false,"0":false},"modTrunk":-1,"modSpeakers":-1,"modOrnaments":-1,"wheelSize":0.0,"wheelColor":156,"modArmor":-1,"wheelWidth":0.0,"extras":{"2":false,"1":false},"neonColor":[255,0,255],"wheels":1,"plateIndex":4,"modRoof":-1,"modStruts":-1,"modXenon":false,"xenonColor":255,"modHorns":-1,"modSpoilers":-1,"modFender":-1,"modSmokeEnabled":false,"tyreSmokeColor":[255,255,255],"oilLevel":5,"modVanityPlate":-1,"modLivery":-1,"modAPlate":-1,"modBrakes":-1,"modSuspension":-1,"modTurbo":false,"modFrame":-1,"dirtLevel":3,"modKit21":-1,"modWindows":-1,"modKit47":-1,"modSeats":-1,"neonEnabled":[false,false,false,false],"modKit49":-1,"modAerials":-1,"modHood":-1,"bodyHealth":1000,"engineHealth":1000,"modPlateHolder":-1,"plate":"03APK213","interiorColor":0,"modRightFender":-1}', '03APK213', NULL, 'police', 100, 1000, 1000, 0, 0, 0, NULL, NULL, NULL, NULL, 0.0206215, 0, 0, 0, 0);

-- Structure for `players`
DROP TABLE IF EXISTS `players`;
CREATE TABLE `players` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(10) unsigned DEFAULT NULL,
  `citizenid` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cid` int(11) DEFAULT NULL,
  `license` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `money` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `charinfo` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `job` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `gang` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `inventory` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_logged_out` timestamp NULL DEFAULT NULL,
  `last_property` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skills` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`citizenid`),
  KEY `id` (`id`),
  KEY `last_updated` (`last_updated`),
  KEY `license` (`license`)
) ENGINE=InnoDB AUTO_INCREMENT=5625 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `players`
INSERT INTO `players` (`id`, `userId`, `citizenid`, `cid`, `license`, `name`, `money`, `charinfo`, `job`, `gang`, `position`, `metadata`, `inventory`, `phone_number`, `last_updated`, `last_logged_out`, `last_property`, `skills`) VALUES
(1, 1, 'ETK100KY', 1, 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'ChillyCrab8454', '{"cash":999991006,"crypto":0,"bank":1000972878150}', '{"lastname":"Mkz","phone":"1211094579","firstname":"Pierre","nationality":"American","birthdate":"2006-12-30","account":"US01QBX3913365160","cid":1,"gender":0,"backstory":"placeholder backstory"}', '{"bankAuth":true,"grade":{"level":5,"name":"Coronel"},"payment":58,"onduty":false,"type":"leo","label":"Policia","isboss":true,"name":"police"}', '{"bankAuth":false,"grade":{"level":0,"name":"Prospector"},"label":"Ballas","isboss":false,"name":"ballas"}', '{"x":388.73406982421877,"y":-1613.3011474609376,"z":29.2799072265625,"w":306.1417236328125}', '{"armor":0,"inside":{"apartment":[]},"staff":"group.admin","jailitems":[],"thirst":0,"multijob":[{"stored":true,"grade":4,"label":"Bombeiros","addedAt":1783188565,"name":"firefighter"},{"grade":5,"label":"Policia","name":"police","addedAt":1783199222}],"licences":{"driver":true,"id":true,"weapon":false},"criminalrecord":{"hasRecord":false},"inlaststand":false,"attachmentcraftingrep":0,"isdead":false,"ishandcuffed":false,"robberyrep":0,"health":200,"jobrep":{"trucker":0,"tow":0,"taxi":0,"hotdog":0},"stress":100,"phone":[],"craftingrep":0,"status":[],"hunger":0,"injail":0,"walletid":"QB-94395332","bloodtype":"A-","callsign":"NO CALLSIGN","dealerrep":0,"optin":true,"tracker":false,"phonedata":{"SerialNumber":30379529,"InstalledApps":[]},"fingerprint":"14JDERTGIN39088"}', '[{"metadata":{"durability":94.44999999999985,"components":[],"serial":"448555LDG773184","ammo":30,"registered":"Pierre Mkz"},"count":1,"slot":1,"name":"WEAPON_CARBINERIFLE_MK2"},{"metadata":{"durability":21.60000000000024,"components":[],"serial":"363570GLZ182474","ammo":18,"registered":"Pierre Mkz"},"count":1,"slot":2,"name":"WEAPON_APPISTOL"},{"metadata":{"durability":100,"components":[]},"count":1,"slot":3,"name":"WEAPON_FLASHLIGHT"},{"metadata":{"backpack_code":"5f3c9366","stash":"backpack_558933","profile":"master_mind","label":"Backpack Master Mind","description":"Backpack Master Mind"},"count":1,"slot":4,"name":"large_backpack"},{"metadata":{"durability":99.1,"components":[],"serial":"173620PAY910717","ammo":0,"registered":"Pierre Mkz"},"count":1,"slot":5,"name":"WEAPON_PISTOL"},{"count":1,"slot":6,"name":"racing_gps"},{"metadata":{"academyId":"GD0JDBRG0O","academyName":"asdasd","expiresAt":1785626273,"owner":"ETK100KY","description":"Titular: Pierre Mkz | Código de barras: FG-GD0JDBRG-ETK100KY-1785626273","ownerName":"Pierre Mkz","barcode":"FG-GD0JDBRG-ETK100KY-1785626273","citizenid":"ETK100KY","identifier":"license2:96d348f246a7b8d3624f6d7190ec5355d126076d","expiresLabel":"01/08/2026 20:17"},"count":1,"slot":7,"name":"gym_pass"},{"count":9785,"slot":10,"name":"ammo-rifle"},{"count":999991006,"slot":11,"name":"money"},{"metadata":{"academyId":"GD0JDBRG0O","academyName":"asdasd","expiresAt":1785634898,"owner":"ETK100KY","description":"Titular: Pierre Mkz | Código de barras: FG-GD0JDBRG-ETK100KY-1785634898","ownerName":"Pierre Mkz","barcode":"FG-GD0JDBRG-ETK100KY-1785634898","citizenid":"ETK100KY","identifier":"license2:96d348f246a7b8d3624f6d7190ec5355d126076d","expiresLabel":"01/08/2026 22:41"},"count":1,"slot":12,"name":"gym_pass"},{"metadata":{"academyId":"34ALHYGSZ3","academyName":"Virozy","expiresAt":1785625898,"owner":"ETK100KY","description":"Titular: Pierre Mkz | Código de barras: FG-34ALHYGS-ETK100KY-1785625898","ownerName":"Pierre Mkz","barcode":"FG-34ALHYGS-ETK100KY-1785625898","citizenid":"ETK100KY","identifier":"license2:96d348f246a7b8d3624f6d7190ec5355d126076d","expiresLabel":"01/08/2026 20:11"},"count":1,"slot":13,"name":"gym_pass"},{"count":4000,"slot":14,"name":"ammo-9"},{"count":32,"slot":15,"name":"ammo-9"}]', '1211094579', 1783461634000.0, 1783460443000.0, NULL, '{"suport":0,"shooting":0,"admin":0,"lung":0,"performance":0,"duvidas":0,"stamina":0,"delivery":0,"staff":0,"reports":0,"fram":0,"driving":0,"jobs":0,"runner":0,"strength":0}');

-- Structure for `playerskins`
DROP TABLE IF EXISTS `playerskins`;
CREATE TABLE `playerskins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `skin` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`),
  KEY `active` (`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `pr_bomboxplaylists`
DROP TABLE IF EXISTS `pr_bomboxplaylists`;
CREATE TABLE `pr_bomboxplaylists` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` varchar(255) NOT NULL,
  `playlist` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_bomboxplaylists`
INSERT INTO `pr_bomboxplaylists` (`id`, `user`, `playlist`, `created_at`) VALUES
(1, 'ETK100KY', 'Teste', 1780170880000.0);

-- Structure for `pr_bomboxsongs`
DROP TABLE IF EXISTS `pr_bomboxsongs`;
CREATE TABLE `pr_bomboxsongs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `playlist_id` int(11) DEFAULT NULL,
  `url` varchar(255) NOT NULL DEFAULT '0',
  `name` varchar(150) NOT NULL DEFAULT '0',
  `author` varchar(50) NOT NULL DEFAULT '0',
  `maxDuration` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `playlist_id` (`playlist_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_bomboxsongs`
INSERT INTO `pr_bomboxsongs` (`id`, `playlist_id`, `url`, `name`, `author`, `maxDuration`) VALUES
(1, 1, 'https://www.youtube.com/watch?v=uSiHqxgE2d0&pp=ygURaXMgdGhpcyByb2FkIGphY2s%3D', 'Is this road jack', 'Rey Charles', 123);

-- Structure for `pr_boomboxplaylists`
DROP TABLE IF EXISTS `pr_boomboxplaylists`;
CREATE TABLE `pr_boomboxplaylists` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` varchar(255) NOT NULL,
  `playlist` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_boomboxplaylists`
INSERT INTO `pr_boomboxplaylists` (`id`, `user`, `playlist`, `created_at`) VALUES
(1, 'ETK100KY', 'Rock', 1780790281000.0);

-- Structure for `pr_boomboxsongs`
DROP TABLE IF EXISTS `pr_boomboxsongs`;
CREATE TABLE `pr_boomboxsongs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `playlist_id` int(11) DEFAULT NULL,
  `url` varchar(255) NOT NULL DEFAULT '0',
  `name` varchar(150) NOT NULL DEFAULT '0',
  `author` varchar(50) NOT NULL DEFAULT '0',
  `maxDuration` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `playlist_id` (`playlist_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_boomboxsongs`
INSERT INTO `pr_boomboxsongs` (`id`, `playlist_id`, `url`, `name`, `author`, `maxDuration`) VALUES
(1, 1, 'https://www.youtube.com/watch?v=etAIpkdhU9Q&pp=ygURaGVsbHMgYmVsbHMgYWMvZGM%3D', 'Hells Bells', 'AC/DC', 5);

-- Structure for `pr_carkeys`
DROP TABLE IF EXISTS `pr_carkeys`;
CREATE TABLE `pr_carkeys` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `barcode` varchar(20) NOT NULL COMMENT 'Código de barras único da chave (metadata)',
  `citizenid` varchar(50) NOT NULL COMMENT 'CitizenID do dono da chave',
  `plate` varchar(15) NOT NULL COMMENT 'Placa do veículo',
  `key_type` varchar(20) NOT NULL DEFAULT 'permanent' COMMENT 'permanent | temporary | single_use',
  `sound` varchar(50) NOT NULL DEFAULT 'lock' COMMENT 'Nome do som configurado',
  `motor` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 = liga motor ao destrancar',
  `level` varchar(20) NOT NULL DEFAULT 'original' COMMENT 'original | copy',
  `distance` float NOT NULL DEFAULT 5 COMMENT 'Distância do sinal (metros)',
  `expires_at` bigint(20) DEFAULT NULL COMMENT 'Timestamp UNIX de expiração (apenas temporary)',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `barcode` (`barcode`),
  KEY `idx_barcode` (`barcode`),
  KEY `idx_citizenid` (`citizenid`),
  KEY `idx_plate` (`plate`)
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8mb4 COMMENT='Configurações individuais das chaves de veículo';

-- Data for `pr_carkeys`
INSERT INTO `pr_carkeys` (`id`, `barcode`, `citizenid`, `plate`, `key_type`, `sound`, `motor`, `level`, `distance`, `expires_at`, `created_at`) VALUES
(21, 'MELILJRI6DYZ', 'ETK100KY', '85JRM020', 'permanent', 'tranca_2', 0, 'copy', 10, NULL, 1776542430000.0),
(22, 'JUYVFPRMTAOT', 'ETK100KY', '85JRM020', 'permanent', 'tranca_1', 0, 'original', 10, NULL, 1776542432000.0),
(23, '4M52DJ56XUYA', 'ETK100KY', '85JRM020', 'permanent', 'tranca_2', 1, 'original', 12, NULL, 1776542433000.0),
(24, '796429WZF454992', 'ETK100KY', '48DEQ796', 'permanent', 'tranca_2', 0, 'original', 30, NULL, 1776641827000.0),
(25, '148278ALU970306', 'ETK100KY', '65JYJ213', 'permanent', 'tranca_1', 1, 'original', 15, NULL, 1776644952000.0),
(26, '582232VYO848095', 'ETK100KY', '48DEQ796', 'permanent', 'tranca_2', 0, 'original', 30, NULL, 1776658218000.0),
(27, '432706XNH465765', 'ETK100KY', '27DML069', 'permanent', 'tranca_2', 1, 'original', 19, NULL, 1776699551000.0),
(28, '480722TBP233572', 'ETK100KY', '06SRV267', 'permanent', 'tranca_1', 0, 'original', 5, NULL, 1776699565000.0),
(29, '417304LSR268776', 'ETK100KY', '06SRV267', 'permanent', 'tranca_1', 0, 'copy', 5, NULL, 1776699576000.0),
(30, '268451KKS985892', 'ETK100KY', '27DML069', 'permanent', 'tranca_1', 0, 'copy', 5, NULL, 1776699585000.0),
(31, '147823FAV946792', 'ETK100KY', '7JQ835DD', 'permanent', 'tranca_1', 0, 'original', 5, NULL, 1776737406000.0),
(50, '181301QHB454993', 'ETK100KY', '9TT664RY', 'permanent', 'tranca_2', 1, 'original', 30, NULL, 1776981868000.0),
(52, '743974OSC201423', 'ETK100KY', '9TT664RY', 'permanent', 'tranca_1', 0, 'original', 5, NULL, 1776982234000.0),
(56, '653920CKA584915', 'ETK100KY', '9TT664RY', 'permanent', 'tranca_2', 1, 'original', 30, NULL, 1776984278000.0),
(57, '682476BRS183331', 'ETK100KY', '7JQ835DD', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1776998970000.0),
(59, '927767KZJ293963', 'ETK100KY', '0TN672UC', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777047119000.0),
(62, '711250TTL326995', 'ETK100KY', '68LEF814', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777050259000.0),
(63, '516217OCL390395', 'ETK100KY', '3JV702FX', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777053893000.0),
(64, '225071SSH712847', 'ETK100KY', '9OF322ML', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777054252000.0),
(65, '280700AEP761766', 'ETK100KY', '2AZ706MF', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777054794000.0),
(66, '815628ZJQ482748', 'ETK100KY', '6BP688HC', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777055741000.0),
(67, '524633LIV906133', 'ETK100KY', '3GO679UR', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777056191000.0),
(69, '446141UXX643762', 'ETK100KY', '9ZV100VF', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777056701000.0),
(71, '142598BBO953077', 'ETK100KY', '9OR707UW', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777076659000.0),
(72, '791874XUE248072', 'ETK100KY', '1YS253JS', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777076861000.0),
(79, '510803AKJ670147', 'ETK100KY', '1PB999YE', 'permanent', 'tranca_2', 1, 'original', 25, NULL, 1777164652000.0),
(80, '203429WCI488399', 'ETK100KY', '27DML069', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777177036000.0),
(81, '417115JMV670052', 'ETK100KY', '27DML069', 'permanent', 'tranca_2', 1, 'original', 30, NULL, 1777177090000.0),
(82, '903679FIV654651', 'ETK100KY', '9TT664RY', 'permanent', 'tranca_1', 1, 'original', 25, NULL, 1777430853000.0),
(83, '859417YSE469583', 'ETK100KY', '43TE0940', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777757416000.0),
(84, '908605UOT641434', 'ETK100KY', '43TEO940', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1777757434000.0),
(85, '908895NWR267514', 'ETK100KY', '27JRQ239', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1778021621000.0),
(86, '150612TGW485862', 'ETK100KY', '9TT664RY', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1780003517000.0),
(87, '495847DSP995333', 'ETK100KY', '20MKG778', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1780010343000.0),
(88, '607639NUY408726', 'ETK100KY', '06QZC366', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1780018721000.0),
(89, '906934WKT784383', 'ETK100KY', '20MKG778', 'permanent', 'tranca_1', 1, 'original', 30, NULL, 1780554288000.0),
(90, '287664PYD139973', 'ETK100KY', '20MKG778', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1780554321000.0),
(91, '800290KFQ610243', 'ETK100KY', '29ZRE494', 'permanent', 'tranca_1', 1, 'original', 30, NULL, 1781052889000.0),
(92, '307598IYK955769', 'ETK100KY', '69UQX440', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1781055404000.0),
(93, '703889CLL298787', 'ETK100KY', '5GP253BF', 'permanent', 'tranca_2', 1, 'original', 25, NULL, 1781576473000.0),
(94, '108598OCX960589', 'ETK100KY', '49WJI141', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1782429826000.0),
(95, '500713ZRR685818', 'ETK100KY', '42ERT384', 'permanent', 'tranca_1', 0, 'original', 8, NULL, 1782430346000.0);

-- Structure for `pr_elevator_elevator`
DROP TABLE IF EXISTS `pr_elevator_elevator`;
CREATE TABLE `pr_elevator_elevator` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL COMMENT 'Nome do elevador',
  `type` varchar(50) NOT NULL DEFAULT 'public' COMMENT 'Tipo de acesso',
  `job` varchar(50) DEFAULT NULL COMMENT 'Nome do emprego/gang',
  `job_grade` int(11) DEFAULT 0 COMMENT 'Nivel de cargo minimo',
  `password` varchar(50) DEFAULT NULL COMMENT 'Senha de acesso',
  `access_key` varchar(50) DEFAULT NULL COMMENT 'Chave de acesso do cartao',
  `citizenid` varchar(50) DEFAULT NULL COMMENT 'CitizenID do player',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_elevator_elevator`
INSERT INTO `pr_elevator_elevator` (`id`, `name`, `type`, `job`, `job_grade`, `password`, `access_key`, `citizenid`) VALUES
(1, 'Mercadinho', 'public', NULL, NULL, NULL, NULL, NULL),
(2, 'Teste Export', 'public', NULL, NULL, NULL, NULL, NULL);

-- Structure for `pr_elevator_floor`
DROP TABLE IF EXISTS `pr_elevator_floor`;
CREATE TABLE `pr_elevator_floor` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID do andar - 1 id por andar!',
  `elevator_id` int(11) NOT NULL COMMENT 'ID do elevador',
  `name` varchar(50) NOT NULL DEFAULT 'Andar' COMMENT 'Nome de exibicao do andar (ex: T, S1)',
  `floor` int(11) DEFAULT 0 COMMENT 'Ordem/Numero do andar',
  `distance` float DEFAULT 2 COMMENT 'Distância necessária para interagir com o elevador',
  `theme_color` varchar(50) DEFAULT NULL COMMENT 'Cor do tema',
  `theme_background` varchar(50) DEFAULT NULL COMMENT 'Cor do fundo do tema',
  `coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Coordenadas de spawn',
  `interact_coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Payload de interacao: vector3 legado ou prop DUI',
  `access_type` varchar(50) NOT NULL DEFAULT 'public' COMMENT 'Tipo de acesso do andar',
  `access_job` varchar(50) DEFAULT NULL COMMENT 'Emprego/gang do andar',
  `access_job_grade` int(11) DEFAULT 0 COMMENT 'Nivel minimo do emprego/gang',
  `access_password` varchar(50) DEFAULT NULL COMMENT 'Senha do andar',
  `access_key` varchar(50) DEFAULT NULL COMMENT 'Metadata/chave do cartao',
  `access_item` varchar(50) DEFAULT NULL COMMENT 'Item de cartao exigido',
  `access_citizenid` varchar(50) DEFAULT NULL COMMENT 'CitizenID permitido no andar',
  PRIMARY KEY (`id`),
  KEY `fk_elevator_floor_elevator` (`elevator_id`),
  CONSTRAINT `fk_elevator_floor_elevator` FOREIGN KEY (`elevator_id`) REFERENCES `pr_elevator_elevator` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_elevator_floor`
INSERT INTO `pr_elevator_floor` (`id`, `elevator_id`, `name`, `floor`, `distance`, `theme_color`, `theme_background`, `coords`, `interact_coords`, `access_type`, `access_job`, `access_job_grade`, `access_password`, `access_key`, `access_item`, `access_citizenid`) VALUES
(1, 1, '1', 1, 2, '#00F8B8', '#1E7F7E', '{"x":-825.15,"y":-1085.08,"z":11.13,"heading":17.9}', '{"type":"prop","modelName":"ch_prop_casino_keypad_01","rotation":{"x":0.0,"y":0.0,"z":30.4598},"heading":30.4598,"coords":{"x":-825.6362,"y":-1083.5651,"z":11.5823},"mode":"dui","model":-935024926}', 'public', NULL, 0, '123', '', '', NULL),
(2, 1, '2', 2, 2, '#00F8B8', '#1E7F7E', '{"z":11.14,"x":-825.41,"heading":124.67,"y":-1093.22}', '{"coords":{"z":11.5939,"x":-826.4246,"y":-1093.9176},"modelName":"ch_prop_casino_keypad_01","model":-935024926,"type":"prop","heading":118.9366,"rotation":{"z":118.9366,"x":0.0,"y":0.0},"mode":"dui"}', 'public', NULL, 0, NULL, 'teste teste', 'key_card_security', NULL),
(3, 1, '3', 3, 2, '#00F8B8', '#1E7F7E', '{"y":-1116.4,"z":11.18,"x":-812.36,"heading":97.62}', '{"coords":{"y":-1116.5519,"z":11.6344,"x":-813.5065},"modelName":"ch_prop_casino_keypad_01","heading":97.6185,"model":-935024926,"mode":"dui","type":"prop","rotation":{"y":0.0,"z":97.6185,"x":0.0}}', 'public', NULL, 0, NULL, NULL, NULL, NULL),
(4, 1, '4', 4, 2, '#00F8B8', '#1E7F7E', '{"x":-810.52,"heading":35.54,"z":11.25,"y":-1080.36}', '{"mode":"dui","coords":{"x":-811.0906,"z":11.4566,"y":-1079.1892},"modelName":"ch_prop_casino_keypad_01","type":"prop","heading":35.5034,"model":-935024926,"rotation":{"x":0.0,"z":35.5034,"y":0.0}}', 'public', 'police', 2, '123456', NULL, NULL, NULL),
(5, 2, '1', 1, 2, '#00F8B8', '#1E7F7E', '{"z":31.71,"y":-902.36,"x":-783.63,"heading":344.16}', '{"type":"prop","modelName":"ch_prop_casino_keypad_01","heading":344.1649,"model":-935024926,"coords":{"z":32.1586,"y":-901.4014,"x":-783.3572},"rotation":{"z":-15.8351,"y":0.0,"x":0.0},"mode":"dui"}', 'public', NULL, 0, NULL, NULL, NULL, NULL),
(6, 2, '2', 2, 2, '#00F8B8', '#1E7F7E', '{"z":31.71,"y":-902.75,"x":-780.7,"heading":317.8}', '{"type":"prop","modelName":"ch_prop_casino_keypad_01","heading":329.4964,"model":-935024926,"coords":{"z":32.1586,"y":-901.8898,"x":-780.1882},"rotation":{"z":-30.5036,"y":0.0,"x":0.0},"mode":"dui"}', 'public', NULL, 0, NULL, NULL, NULL, NULL);

-- Structure for `pr_nitrous`
DROP TABLE IF EXISTS `pr_nitrous`;
CREATE TABLE `pr_nitrous` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(255) NOT NULL,
  `kitnitro` int(11) NOT NULL DEFAULT 0,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `bottleamount` int(11) NOT NULL DEFAULT 0,
  `bottletype` varchar(64) NOT NULL DEFAULT '',
  `usage` float NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `plate` (`plate`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_nitrous`
INSERT INTO `pr_nitrous` (`id`, `plate`, `kitnitro`, `metadata`, `bottleamount`, `bottletype`, `usage`, `created_at`) VALUES
(21, '20MKG778', 1, '{"bottles":[{"bottlePower":85.0,"flameColor":"#00ffff","bottleSize":50,"offset":{"x":-0.0021,"y":-0.4658,"z":0.0389},"quaternion":{"w":0.9772,"x":-0.1019,"y":0.0269,"z":-0.1841},"model":"garrafanitro","maxShot":50,"item":"nitro16","shot":28.25692026689637,"rotation":{"x":-13.4514,"y":-0.5543,"z":0.0602}}],"purgeProps":[{"quaternion":{"w":0.8155,"x":0.2326,"y":-0.4567,"z":-0.2686},"rotation":{"x":37.2501,"y":-53.9993,"z":4.5001},"model":"springle_prop","offset":{"x":-0.8045,"y":1.7346,"z":-0.2474}},{"quaternion":{"w":0.8922,"x":0.225,"y":-0.3253,"z":-0.218},"rotation":{"x":31.5001,"y":-36.4991,"z":4.5001},"model":"springle_prop","offset":{"x":-0.8011,"y":1.792,"z":-0.2541}},{"quaternion":{"w":0.8486,"x":0.3837,"y":0.3623,"z":-0.0364},"rotation":{"x":37.2501,"y":53.9993,"z":-4.5001},"model":"springle_prop","offset":{"x":0.8124,"y":1.7266,"z":-0.2379}},{"quaternion":{"w":0.9046,"x":0.3308,"y":0.244,"z":-0.1128},"rotation":{"x":31.5001,"y":36.4991,"z":-4.5001},"model":"springle_prop","offset":{"x":0.8017,"y":1.8113,"z":-0.2449}}]}', 1, 'nitro16', 21.7431, 1780595890000.0),
(22, '21LGC345', 1, '{"bottles":[{"item":"nitro1","offset":{"z":0.4454,"x":-0.2539,"y":-1.5257},"bottleSize":50,"bottlePower":85.0,"flameColor":"#6600cc","shot":21.58881508186452,"quaternion":{"z":0.9015,"w":-0.4244,"x":0.0037,"y":-0.0846},"model":"garrafanitro","rotation":{"z":4.0488,"x":-8.9461,"y":3.7444},"maxShot":50},{"item":"nitro1","offset":{"z":0.4502,"x":0.0001,"y":-1.2011},"bottleSize":50,"bottlePower":85.0,"flameColor":"#6600cc","shot":27.44905535876749,"quaternion":{"z":0.2237,"w":0.6712,"x":0.6705,"y":0.2235},"model":"garrafanitro","rotation":{"z":-36.9047,"x":90.031,"y":36.9059},"maxShot":50}],"purgeProps":[{"quaternion":{"z":0.2605,"w":0.8771,"x":0.3053,"y":-0.2637},"offset":{"z":0.0211,"x":-0.7217,"y":1.9046},"rotation":{"z":5.4547,"x":23.5275,"y":-42.634},"model":"springle_prop"},{"quaternion":{"z":0.1438,"w":0.8564,"x":0.1381,"y":0.4762},"offset":{"z":0.103,"x":0.7065,"y":1.9173},"rotation":{"z":-29.7942,"x":21.9902,"y":56.811},"model":"springle_prop"},{"quaternion":{"z":0.3183,"w":0.8581,"x":0.086,"y":0.3937},"offset":{"z":0.0402,"x":0.7221,"y":1.8971},"rotation":{"z":-5.4547,"x":23.5275,"y":42.634},"model":"springle_prop"},{"quaternion":{"z":0.2605,"w":0.8772,"x":0.3052,"y":-0.2638},"offset":{"z":0.0859,"x":-0.6858,"y":1.9468},"rotation":{"z":5.4547,"x":23.5275,"y":-42.634},"model":"springle_prop"}]}', 2, 'nitro1', 50.9621, 1782004832000.0);

-- Structure for `pr_placeable_item`
DROP TABLE IF EXISTS `pr_placeable_item`;
CREATE TABLE `pr_placeable_item` (
  `id` varchar(50) DEFAULT NULL,
  `model` int(11) DEFAULT NULL,
  `item` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `is_box` tinyint(1) DEFAULT 0,
  `freeze` tinyint(1) DEFAULT 1,
  `in_vehicle` tinyint(1) DEFAULT 0,
  `vehicle_plate` varchar(50) DEFAULT NULL,
  `vehicle_offset_x` float DEFAULT 0,
  `vehicle_offset_y` float DEFAULT 0,
  `vehicle_offset_z` float DEFAULT 0,
  `vehicle_offset_h` float DEFAULT 0,
  `x` float DEFAULT NULL,
  `y` float DEFAULT NULL,
  `z` float DEFAULT NULL,
  `heading` float DEFAULT NULL,
  `citizen` varchar(50) DEFAULT NULL,
  `metadata` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `pr_placeable_item`
INSERT INTO `pr_placeable_item` (`id`, `model`, `item`, `quantity`, `is_box`, `freeze`, `in_vehicle`, `vehicle_plate`, `vehicle_offset_x`, `vehicle_offset_y`, `vehicle_offset_z`, `vehicle_offset_h`, `x`, `y`, `z`, `heading`, `citizen`, `metadata`) VALUES
('ZCG-SQJ-RQX', 1644278705, 'water', 1, 1, 0, 1, '21CGX646', -0.376225, -0.566152, 0.965596, -32.0618, 56.2243, -283.46, -52.0852, 327.938, 'ETK100KY', '[]'),
('IIJ-OBX-AJY', 1644278705, 'water', 1, 1, 0, 1, '21CGX646', -0.479476, 1.47861, 0.431157, -117.671, 56.121, -281.415, -52.6196, 242.329, 'ETK100KY', '[]'),
('TMA-TZM-KTY', 1644278705, 'water', 1, 1, 0, 1, '21CGX646', 0.309964, 1.57087, 0.423054, 170.578, 56.9104, -281.323, -52.6277, 170.578, 'ETK100KY', '[]'),
('KUG-JOA-CAU', 1644278705, 'water', 1, 1, 0, 1, '21CGX646', 0.317426, -0.0990132, 0.956409, 88.9016, 56.9179, -282.993, -52.0943, 88.9016, 'ETK100KY', '[]'),
('JNM-VTB-RDR', 746336278, 'water', 1, 0, 0, 1, '61TLK986', 0.120044, -1.18589, 0.299435, 60.1557, 273.897, -337.86, 45.0113, 26.9875, 'ETK100KY', '[]'),
('HME-VHY-BES', 1644278705, 'water', 5, 1, 0, 0, NULL, 0, 0, 0, 0, 440.719, -474.715, 37.6003, 265.235, 'ETK100KY', '[]'),
('FTF-BOA-GFU', 1644278705, 'water', 3, 1, 0, 0, NULL, 0, 0, 0, 0, 440.326, -474.677, 37.6003, 265.891, 'ETK100KY', '[]'),
('DHE-UPG-EYF', 242383520, 'jerry_can', 1, 0, 0, 0, NULL, 0, 0, 0, 0, 440.082, -475.445, 38.3364, 353.356, 'ETK100KY', '[]'),
('ANK-MGA-MBB', 242383520, 'jerry_can', 1, 0, 0, 1, '42JMW675', -0.326903, -0.710547, 0.151793, -5.22075, 1746.55, 1794.56, 76.9571, 342.71, 'ETK100KY', '[]'),
('TNO-IMR-XMX', 242383520, 'jerry_can', 1, 0, 0, 1, '42JMW675', 0.126524, -0.691094, 0.121463, -1.79347, 1746.99, 1794.48, 76.9251, 346.138, 'ETK100KY', '[]'),
('MQN-IDS-ZXH', 1644278705, 'water', 24, 1, 0, 1, '42JMW675', 0.0123544, -1.57452, -0.0405774, 13.6888, 1746.7, 1793.64, 76.7954, 1.61986, 'ETK100KY', '[]'),
('QKH-BWQ-TSH', 1644278705, 'water', 7, 1, 0, 0, NULL, 0, 0, 0, 0, 1712.72, 1594.92, 83.9287, 78.9036, 'ETK100KY', '[]'),
('EKV-BXX-LKC', 1644278705, 'water', 1, 1, 0, 1, '42JMW675', -0.488176, -2.77573, -0.0371646, -3.8721, 1745.96, 1792.57, 76.8434, 344.059, 'ETK100KY', '[]'),
('FNF-PBC-HQE', 242383520, 'jerry_can', 1, 0, 0, 1, '61TLK986', 0.0215313, -1.79751, 0.181459, 94.3378, 273.48, -338.319, 44.8971, 61.1696, 'ETK100KY', '[]'),
('DKS-IRH-LWH', 1644278705, 'water', 1, 1, 0, 1, '61TLK986', -0.718046, -0.936329, 0.119218, -179.679, 273.332, -337.194, 44.8279, 147.153, 'ETK100KY', '[]'),
('WKS-VJY-DYE', 1644278705, 'water', 1, 1, 0, 1, '61TLK986', 0.0531909, -2.37116, 0.0508081, -302.767, 273.193, -338.817, 44.7701, 24.0649, 'ETK100KY', '[]'),
('LZF-SDB-IRK', 1644278705, 'water', 1, 1, 0, 1, '61TLK986', -0.731563, -0.940585, -0.043024, 0.636787, 273.318, -337.191, 44.6657, 327.469, 'ETK100KY', '[]'),
('FPB-YTJ-CGS', 746336278, 'water', 1, 0, 0, 1, '61TLK986', 0.394899, -1.23476, 0.0244912, 85.3946, 274.1, -338.053, 44.7372, 52.2264, 'ETK100KY', '[]'),
('IAJ-QDB-YKT', 746336278, 'water', 1, 0, 0, 1, '61TLK986', -0.00926721, -0.885122, 0.0765629, 3.54542, 273.953, -337.539, 44.7863, 330.377, 'ETK100KY', '[]'),
('NJH-DTH-DOG', 746336278, 'water', 1, 0, 0, 1, '61TLK986', 0.174225, -0.885056, 0.0764414, 0.243164, 274.107, -337.639, 44.7865, 327.075, 'ETK100KY', '[]'),
('AGP-ISF-RAD', 1644278705, 'water', 1, 1, 0, 1, '61TLK986', -0.405507, -0.916179, -0.058183, -179.992, 273.604, -337.349, 44.651, 146.84, 'ETK100KY', '[]'),
('MVR-UJT-AMS', 1644278705, 'water', 1, 1, 0, 1, '61TLK986', -0.402947, -0.911719, 0.104059, 3.15457, 273.609, -337.346, 44.8132, 329.986, 'ETK100KY', '[]'),
('BJE-PLK-AQH', 1644278705, 'water', 1, 1, 0, 1, '61TLK986', -0.403132, -0.93498, 0.266301, 0.442139, 273.597, -337.364, 44.9756, 327.274, 'ETK100KY', '[]'),
('RWL-BGA-BHC', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 945.446, 443.378, 106.931, 89.9555, 'ETK100KY', '[]'),
('OXT-TAP-RMW', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 945.575, 443.338, 107.027, 96.0492, 'ETK100KY', '[]'),
('PHV-IOT-BJR', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 945.477, 444.029, 106.96, 96.0492, 'ETK100KY', '[]'),
('XLD-GKS-OBU', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 945.605, 444.016, 107.059, 97.5675, 'ETK100KY', '[]'),
('RZP-VEU-EBE', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 945.734, 444, 107.158, 97.5675, 'ETK100KY', '[]'),
('DXG-MJJ-QQB', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 1153.27, 614.566, 111.39, 322.931, 'ETK100KY', '[]'),
('YWN-GXA-OEW', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 1153.38, 614.514, 111.514, 324.443, 'ETK100KY', '[]'),
('IJU-EMV-MEY', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 1153.48, 614.454, 111.637, 324.443, 'ETK100KY', '[]'),
('PNF-YNJ-BXI', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 1152.66, 614.777, 111.801, 324.381, 'ETK100KY', '[]'),
('WDF-TUA-RVN', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 1150.62, 613.171, 111.427, 323.842, 'ETK100KY', '[]'),
('LGT-MDH-CMR', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -1001.31, 5347.77, 69.935, 33.7221, 'ETK100KY', '[]'),
('AXF-RWZ-XHM', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -1000.93, 5347.41, 69.9797, 225.295, 'ETK100KY', '[]'),
('DKO-OJV-BDE', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 1594.59, 1362.23, 105.615, 96.9306, 'ETK100KY', '[]'),
('TUG-HKX-IFS', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, 1595.01, 1362.35, 105.324, 310.772, 'ETK100KY', '[]'),
('OBU-BNJ-XVM', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -1000.94, 5347.37, 70.1329, 84.067, 'ETK100KY', '[]'),
('PHK-UXH-PCM', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -1001.39, 5347.78, 70.0776, 124.354, 'ETK100KY', '[]'),
('SDO-VJJ-IKM', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -2097.51, 4458.54, 60.8469, 5.78242, 'ETK100KY', '[]'),
('NWI-IFC-SBL', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -2097.43, 4458.58, 60.9911, 5.78242, 'ETK100KY', '[]'),
('SZK-TLE-JNV', 746336278, 'water', 1, 0, 0, 0, NULL, 0, 0, 0, 0, -2593.97, 3376.13, 13.5663, 66.3002, 'ETK100KY', '[]'),
('EPG-KAZ-NCX', 746336278, 'water', 1, 0, 0, 0, NULL, 0, 0, 0, 0, -2593.95, 3376.05, 13.5889, 63.5254, 'ETK100KY', '[]'),
('RBZ-MSV-FBM', 746336278, 'water', 1, 0, 0, 0, NULL, 0, 0, 0, 0, -2593.82, 3376.03, 13.6081, 98.3166, 'ETK100KY', '[]'),
('LHT-QMY-DIM', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -2593.36, 3375.82, 13.5399, 98.3161, 'ETK100KY', '[]'),
('GEN-GTO-AMT', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -2593.38, 3375.86, 13.7002, 98.3148, 'ETK100KY', '[]'),
('KTD-GZT-DCR', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -2345.46, 3087.73, 32.4573, 276.039, 'ETK100KY', '[]'),
('LGO-RSE-DVW', 1644278705, 'water', 1, 1, 0, 0, NULL, 0, 0, 0, 0, -2345.44, 3087.46, 32.4197, 274.154, 'ETK100KY', '[]');

-- Structure for `pr_stance`
DROP TABLE IF EXISTS `pr_stance`;
CREATE TABLE `pr_stance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(15) NOT NULL COMMENT 'Placa do veiculo',
  `vehicle_meta` mediumtext DEFAULT '{}' COMMENT 'Metadata da handling completa salva do veiculo',
  `config_meta` mediumtext DEFAULT '{}' COMMENT 'Configuracao e preferencias completa da suspensao',
  `suspension` int(11) NOT NULL DEFAULT 0 COMMENT 'Suspensao instalada = 1 | nao instalada = 0',
  `cambage` int(11) NOT NULL DEFAULT 0 COMMENT 'Kit Cambagem instalada = 1 | nao instalada = 0',
  `angle` int(11) NOT NULL DEFAULT 0 COMMENT 'Kit Angulo instalada = 1 | nao instalada = 0',
  `shock` int(11) NOT NULL DEFAULT 0 COMMENT 'Amortecedor instalada = 1 | nao instalada = 0',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plate` (`plate`)
) ENGINE=InnoDB AUTO_INCREMENT=3709 DEFAULT CHARSET=utf8mb4 COMMENT='Configuracoes individuais de veiculo';

-- Data for `pr_stance`
INSERT INTO `pr_stance` (`id`, `plate`, `vehicle_meta`, `config_meta`, `suspension`, `cambage`, `angle`, `shock`, `created_at`, `updated_at`) VALUES
(1, '9TT664RY', '{"fSuspensionRaise":0.0,"wheelOffset":{"2":0.0,"3":0.0,"0":0.0,"1":0.0,"4":0.0,"5":0.0},"wheelCamber":{"2":0.0,"3":0.0,"0":0.0,"1":0.0,"4":0.0,"5":0.0},"tyreSize":{"rear":{"visualWidth":0.0,"colliderSize":0.0,"rimSize":0.0,"visualSize":0.0,"colliderWidth":0.0},"front":{"visualWidth":0.0,"colliderSize":0.0,"rimSize":0.0,"visualSize":0.0,"colliderWidth":0.0}},"fDeformationDamageMult":0.7,"fSuspensionBiasFront":0.5}', '{"suspension":{"rear":0.00999999999999,"front":0.00999999999999},"steering":{"angle":45},"installed":{"angle":false,"suspension":false,"shock":false,"cambage":false},"trackwidth":{"rear":0.86,"front":0,"center":0},"tyre":{"rear":{"rimSize":0.3302,"visualSize":0.6604,"colliderSize":0.3302,"visualWidth":0.75,"aspect":0,"rim":26,"width":750,"colliderWidth":0.75},"front":{"rimSize":0.3302,"visualSize":0.6604,"colliderSize":0.3302,"visualWidth":0.75,"aspect":0,"rim":26,"width":750,"colliderWidth":0.75}},"naturalSuspension":0,"bounce":{"raise":0.05,"active":false,"cycleTime":500,"lower":-0.05},"nui":{"limiar":50,"scale":1.31,"posY":388,"angWheel":45,"altura":-1,"opacity":1,"posX":111,"ssOn":true,"posFixed":false,"suspIdx":0},"camber":{"rear":7,"front":0,"center":0}}', 1, 1, 1, 1, 1777866413000.0, 1778021462000.0),
(1316, '27JRQ239', '{"fSuspensionBiasFront":0.5,"fDeformationDamageMult":0.7,"wheelOffset":{"0":0.0,"5":0.0,"4":0.0,"3":0.0,"2":0.0,"1":0.0},"wheelCamber":{"0":0.0,"5":0.0,"4":0.0,"3":0.0,"2":0.0,"1":0.0},"fSuspensionRaise":0.0,"tyreSize":{"rear":{"colliderSize":0.0,"visualWidth":0.0,"colliderWidth":0.0,"visualSize":0.0,"rimSize":0.0},"front":{"colliderSize":0.0,"visualWidth":0.0,"colliderWidth":0.0,"visualSize":0.0,"rimSize":0.0}}}', '{"tyre":{"rear":{"colliderSize":0.35784999999999,"width":600,"visualWidth":0.6,"colliderWidth":0.6,"visualSize":0.71569999999999,"aspect":1,"rimSize":0.35559999999999,"rim":28},"front":{"colliderSize":0.35784999999999,"width":600,"visualWidth":0.6,"colliderWidth":0.6,"visualSize":0.71569999999999,"aspect":1,"rimSize":0.35559999999999,"rim":28}},"bounce":{"raise":0.05,"active":false,"cycleTime":500,"lower":-0.05},"naturalSuspension":0,"steering":{"angle":60},"trackwidth":{"rear":0.81,"center":0,"front":0.81},"nui":{"angWheel":60,"altura":-2,"suspIdx":0,"opacity":0.93,"posY":252,"posX":290,"scale":1.47,"limiar":65,"posFixed":false,"ssOn":false},"installed":{"suspension":false,"cambage":false,"shock":false,"angle":false},"suspension":{"rear":0.15,"front":0.15},"camber":{"rear":3.5,"center":0,"front":3.5}}', 1, 1, 1, 1, 1778021630000.0, 1778028914000.0),
(2723, '69UQX440', '{"fDeformationDamageMult":0.7,"tyreSize":{"rear":{"colliderWidth":0.0,"visualWidth":0.0,"colliderSize":0.0,"visualSize":0.0,"rimSize":0.0},"front":{"colliderWidth":0.0,"visualWidth":0.0,"colliderSize":0.0,"visualSize":0.0,"rimSize":0.0}},"fSuspensionBiasFront":0.5,"fSuspensionRaise":0.0,"wheelOffset":{"0":0.0,"1":0.0,"2":0.0,"3":0.0,"4":0.0,"5":0.0},"wheelCamber":{"0":0.0,"1":0.0,"2":0.0,"3":0.0,"4":0.0,"5":0.0}}', '{"nui":{"opacity":1,"scale":1.31,"posX":111,"limiar":50,"angWheel":60,"posY":86,"suspIdx":2,"posFixed":false,"altura":-1.6,"ssOn":true},"naturalSuspension":2,"camber":{"front":3,"center":0,"rear":2},"bounce":{"raise":0.05,"active":false,"lower":-0.05,"cycleTime":500},"installed":{"cambage":false,"angle":false,"suspension":false,"shock":false},"tyre":{"front":{"colliderWidth":0.625,"width":625,"rimSize":0.21589999999999,"visualWidth":0.625,"colliderSize":0.35314999999999,"rim":17,"visualSize":0.70629999999999,"aspect":61},"rear":{"colliderWidth":0.625,"width":625,"rimSize":0.21589999999999,"visualWidth":0.625,"colliderSize":0.35314999999999,"rim":17,"visualSize":0.70629999999999,"aspect":61}},"trackwidth":{"front":0.85,"center":0,"rear":0.86},"suspension":{"front":-0.1,"rear":-0.1},"steering":{"angle":60}}', 1, 1, 1, 0, 1781055170000.0, 1781055904000.0);

-- Structure for `pr_truck_areas`
DROP TABLE IF EXISTS `pr_truck_areas`;
CREATE TABLE `pr_truck_areas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicle_zone` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `unload_zone` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_truck_areas`
INSERT INTO `pr_truck_areas` (`id`, `name`, `description`, `vehicle_zone`, `unload_zone`, `created_at`, `updated_at`) VALUES
(1, 'Teste area 1', 'Teste area 1 descricao', '[{"y":4811.48,"z":40.67,"x":1734.41},{"y":4820.02,"z":40.29,"x":1747.74},{"y":4808.48,"z":40.44,"x":1749.65}]', '[{"y":4774.06,"z":40.61,"x":1743.46},{"y":4773.4,"z":40.59,"x":1749.98},{"y":4770,"z":40.65,"x":1743.97}]', 1779056041000.0, 1779056441000.0),
(2, 'Teste rocha', 'rocha testando', '[{"y":-3207.99,"x":1174.59,"z":5.03},{"y":-3191.47,"x":1174.57,"z":5.03},{"y":-3191.86,"x":1196.13,"z":5.03},{"y":-3207.99,"x":1193.87,"z":5.03}]', '[{"y":-3230.69,"x":1196.49,"z":4.95},{"y":-3247.28,"x":1195.43,"z":5.68},{"y":-3247.41,"x":1207.52,"z":4.64},{"y":-3230.39,"x":1207.12,"z":4.97}]', 1779066704000.0, 1779066704000.0);

-- Structure for `pr_truck_player_prizes`
DROP TABLE IF EXISTS `pr_truck_player_prizes`;
CREATE TABLE `pr_truck_player_prizes` (
  `identifier` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prize_id` int(11) NOT NULL,
  `claimed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`identifier`,`prize_id`),
  KEY `fk_pr_truck_player_prizes_id` (`prize_id`),
  CONSTRAINT `fk_pr_truck_player_prizes_id` FOREIGN KEY (`prize_id`) REFERENCES `pr_truck_prizes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_truck_player_prizes`
INSERT INTO `pr_truck_player_prizes` (`identifier`, `prize_id`, `claimed_at`) VALUES
('ETK100KY', 1, 1778948748000.0),
('ETK100KY', 4, 1779066471000.0),
('ETK100KY', 11, 1779039328000.0);

-- Structure for `pr_truck_player_tablet_settings`
DROP TABLE IF EXISTS `pr_truck_player_tablet_settings`;
CREATE TABLE `pr_truck_player_tablet_settings` (
  `identifier` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `citizenid` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `language` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pt-BR',
  `theme` enum('dark','light') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dark',
  `notifications_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `tablet_scale` float NOT NULL DEFAULT 1,
  `xp` int(11) NOT NULL DEFAULT 0,
  `level` int(11) NOT NULL DEFAULT 1,
  `earnings` int(11) NOT NULL DEFAULT 0,
  `deliveries` int(11) NOT NULL DEFAULT 0,
  `rating` float NOT NULL DEFAULT 0,
  `success_rate` float NOT NULL DEFAULT 0,
  `partner_earnings` int(11) NOT NULL DEFAULT 0,
  `partner_deliveries` int(11) NOT NULL DEFAULT 0,
  `partner_rating` float NOT NULL DEFAULT 0,
  `partner_success_rate` float NOT NULL DEFAULT 0,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`identifier`),
  KEY `idx_pr_truck_player_tablet_citizenid` (`citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_truck_player_tablet_settings`
INSERT INTO `pr_truck_player_tablet_settings` (`identifier`, `citizenid`, `language`, `theme`, `notifications_enabled`, `tablet_scale`, `xp`, `level`, `earnings`, `deliveries`, `rating`, `success_rate`, `partner_earnings`, `partner_deliveries`, `partner_rating`, `partner_success_rate`, `metadata`, `created_at`, `updated_at`) VALUES
('ETK100KY', NULL, 'pt-BR', 'dark', 0, 1.6, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 1778809031000.0, 1779056804000.0);

-- Structure for `pr_truck_prizes`
DROP TABLE IF EXISTS `pr_truck_prizes`;
CREATE TABLE `pr_truck_prizes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `level_required` int(11) NOT NULL,
  `title` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rewards` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_truck_prizes`
INSERT INTO `pr_truck_prizes` (`id`, `level_required`, `title`, `description`, `image`, `rewards`, `metadata`) VALUES
(1, 1, 'Teste premio', 'teste teste', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"name":"ammo-22","count":6},{"name":"ammo-38","count":9},{"name":"ammo-musket","count":3},{"name":"ammo-shotgun","count":5},{"name":"gasmask","count":2}]', '["lista","premio","coco","teimoso"]'),
(2, 1, 'Teste 2 de premio', 'test 2 de premio', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"name":"ammo-22","count":1},{"name":"ammo-38","count":4},{"name":"ammo-musket","count":2},{"name":"gasmask","count":4}]', '["test2","level1"]'),
(3, 1, 'Teste 2 de premio', 'test 2 de premio', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"name":"ammo-22","count":1},{"name":"ammo-38","count":4},{"name":"ammo-musket","count":2},{"name":"gasmask","count":4}]', '["test2","level1"]'),
(4, 2, 'teste level 2', 'descriçao', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"name":"firework1","count":1},{"name":"ammo-grenade","count":1},{"name":"ammo-50","count":1},{"name":"advancedlockpick","count":1},{"name":"WEAPON_ASSAULTSMG","count":1}]', '["teste","level","tenta"]'),
(5, 2, 'TETAS level 2', 'descriçao extra de teste', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"name":"firework1","count":1},{"name":"ammo-grenade","count":1},{"name":"ammo-50","count":1},{"name":"advancedlockpick","count":1},{"name":"WEAPON_ASSAULTSMG","count":1},{"name":"ammo-shotgun","count":1},{"name":"ammo-38","count":1},{"name":"ammo-22","count":1},{"name":"ammo-heavysniper","count":1},{"name":"ammo-musket","count":1}]', '["teste","level","tenta"]'),
(6, 3, 'teste premio 3', 'descricao', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"count":9,"name":"ammo-heavysniper"},{"count":4,"name":"ammo-musket"},{"count":2,"name":"ammo-shotgun"}]', '["premio","ddd","hhh"]'),
(7, 3, 'teste premio 3', 'descricao', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"count":9,"name":"ammo-heavysniper"},{"count":4,"name":"ammo-musket"},{"count":2,"name":"ammo-shotgun"}]', '["premio","ddd","hhh"]'),
(8, 3, 'premio', 'tetas premiada', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"name":"ammo-musket","count":5}]', '["tetas","tetudas"]'),
(9, 3, 'premio', 'tetas premiada', 'https://png.pngtree.com/element_our/png/20181109/realistic-trophy-gold-cup-png_235093.jpg', '[{"name":"ammo-musket","count":5}]', '["tetas","tetudas"]'),
(10, 4, 'KKKKK', 'lasdasd asdkas dasd as d', 'https://png.pngtree.com/png-clipart/20241231/original/pngtree-3d-championship-football-trophy-on-transparent-background-png-image_18421309.png', '[{"count":1,"name":"WEAPON_ASSAULTSHOTGUN"},{"count":1,"name":"bandage"},{"count":1,"name":"bandsofnotes"},{"count":1,"name":"WEAPON_ASSAULTRIFLE"},{"count":1,"name":"WEAPON_ASSAULTRIFLE_MK2"}]', '["copa","mundo","campeao"]'),
(11, 4, 'Teste Vehicle', 'premio com veiculo gratis', 'https://static.vecteezy.com/system/resources/thumbnails/049/678/481/small/golden-trophy-on-display-representing-victory-and-achievement-transparent-png.png', '[{"count":1,"name":"radiocell"},{"count":1,"name":"advancedlockpick"},{"count":1,"name":"advancedrepairkit"},{"count":1,"name":"weed_ak47_seed"},{"count":1,"name":"350z"},{"count":1,"name":"l35"}]', '["car","master","veiculo"]');

-- Structure for `pr_truck_tablet_settings`
DROP TABLE IF EXISTS `pr_truck_tablet_settings`;
CREATE TABLE `pr_truck_tablet_settings` (
  `id` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `default_language` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `default_theme` enum('dark','light') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'light',
  `allow_light_theme` tinyint(1) NOT NULL DEFAULT 1,
  `notifications_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `tablet_scale` float NOT NULL DEFAULT 1,
  `vehicle_img_url` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `peds_img_url` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ox_inventory_img_path` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ox_inventory_items_path` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_truck_tablet_settings`
INSERT INTO `pr_truck_tablet_settings` (`id`, `default_language`, `default_theme`, `allow_light_theme`, `notifications_enabled`, `tablet_scale`, `vehicle_img_url`, `peds_img_url`, `ox_inventory_img_path`, `ox_inventory_items_path`, `created_at`, `updated_at`) VALUES
(1, 'en-USA', 'dark', 1, 1, 1.6, 'https://docs.fivem.net/vehicles/%s.webp', 'https://docs.fivem.net/peds/%s.webp', 'nui://ox_inventory/web/images/%s.png', 'ox_inventory/data/items.lua', 1778802648000.0, 1778808262000.0);

-- Structure for `pr_truck_transporters`
DROP TABLE IF EXISTS `pr_truck_transporters`;
CREATE TABLE `pr_truck_transporters` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level_required` int(11) NOT NULL DEFAULT 0,
  `banner` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicle_spawn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `trailer_spawn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `assistant_spawn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `ped_spawn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `fiscal_spawn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `freight_spawn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_truck_transporters`
INSERT INTO `pr_truck_transporters` (`id`, `name`, `description`, `level_required`, `banner`, `vehicle_spawn`, `trailer_spawn`, `assistant_spawn`, `ped_spawn`, `fiscal_spawn`, `freight_spawn`, `created_at`, `updated_at`) VALUES
(1, 'Teste', 'asdasdasdasd', 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGNZ2GDDwqgsPTFGbniD0aqG3PF1d8qAmUbw&s', '[{"x":1738.78,"y":4800.31,"model":"hauler","heading":0,"z":40.61},{"x":1743.22,"y":4801.42,"model":"hauler","heading":0,"z":40.5},{"x":1749.27,"y":4804.42,"model":"hauler","heading":0,"z":40.04},{"x":1753.98,"y":4807.35,"model":"hauler","heading":0,"z":39.93}]', '[{"x":1743.26,"y":4803.06,"model":"armytanker","heading":0,"z":40.68},{"x":1747.38,"y":4804.97,"model":"armytanker","heading":0,"z":40.44},{"x":1753.33,"y":4805.87,"model":"armytanker","heading":0,"z":39.76},{"x":1758.01,"y":4806.33,"model":"armytanker","heading":0,"z":39.28},{"x":1761.25,"y":4804.76,"model":"armytanker","heading":0,"z":39.46}]', '[{"x":1764.39,"y":4757.25,"model":"bulldozer","heading":0,"z":40.41},{"x":1758.16,"y":4753.96,"model":"bulldozer","heading":0,"z":40.45},{"x":1752.21,"y":4753.93,"model":"bulldozer","heading":0,"z":40.54},{"x":1747.6,"y":4752.51,"model":"bulldozer","heading":0,"z":40.59},{"x":1741.82,"y":4754.62,"model":"bulldozer","heading":0,"z":40.75}]', '{"x":1744.4,"y":4772.81,"model":"s_m_y_construct_01","heading":0,"z":40.62}', '{"x":1747.87,"y":4771.66,"model":"s_m_y_construct_01","heading":0,"z":40.62}', '{"polyzone":[{"x":1160.18,"y":-3247.11,"z":4.9},{"x":1171.54,"y":-3246.63,"z":4.8},{"x":1172,"y":-3253.65,"z":4.8},{"x":1164.87,"y":-3255.57,"z":4.8}]}', 1779066122000.0, 1779068294000.0),
(2, 'rerere', 'erweras sfsfd sdf sdf', 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTq8Nr12Gn8oTOEweFkwPlozlvVrAJdTdfOGQ&s', '[{"model":"hauler","heading":290,"z":5.03,"y":-3236.58,"x":1183.89},{"model":"hauler","heading":290,"z":5.03,"y":-3242.1,"x":1181.98},{"model":"hauler","heading":290,"z":5.03,"y":-3246.46,"x":1181.85},{"model":"hauler","heading":290,"z":5.03,"y":-3249.33,"x":1181.4},{"model":"hauler","heading":290,"z":5.03,"y":-3251.58,"x":1181.74},{"model":"hauler","heading":290,"z":5.03,"y":-3252.39,"x":1181.61},{"model":"hauler","heading":290,"z":5.03,"y":-3254.37,"x":1181.49}]', '[{"model":"armytanker","heading":0,"z":4.9,"y":-3257.76,"x":1156.02},{"model":"armytanker","heading":0,"z":4.9,"y":-3257.51,"x":1148.27},{"model":"armytanker","heading":0,"z":4.9,"y":-3257.26,"x":1138.25},{"model":"armytanker","heading":0,"z":4.9,"y":-3273.38,"x":1138.7},{"model":"armytanker","heading":0,"z":4.9,"y":-3270.41,"x":1148.19},{"model":"armytanker","heading":0,"z":4.9,"y":-3271.57,"x":1157.73}]', '[{"model":"forklift","heading":0,"z":4.8,"y":-3261.55,"x":1167.27},{"model":"forklift","heading":0,"z":4.8,"y":-3261.48,"x":1163.81},{"model":"forklift","heading":0,"z":4.8,"y":-3266.64,"x":1166.46},{"model":"forklift","heading":0,"z":4.8,"y":-3265.75,"x":1170.41},{"model":"forklift","heading":0,"z":4.8,"y":-3269.5,"x":1171.28},{"model":"forklift","heading":0,"z":4.8,"y":-3273.58,"x":1168.59}]', '[{"model":"s_m_y_construct_01","heading":0,"z":4.8,"y":-3251.52,"x":1166.75},{"model":"s_m_y_construct_01","heading":0,"z":4.8,"y":-3255.99,"x":1163.66},{"model":"s_m_y_construct_01","heading":0,"z":4.81,"y":-3262.76,"x":1163.21}]', '{"model":"s_m_y_construct_01","heading":0,"z":5.03,"y":-3252.09,"x":1177.92}', '{"polyzone":[{"z":5.52,"y":-3260.15,"x":1183.71},{"z":4.9,"y":-3260.1,"x":1175.65},{"z":4.9,"y":-3275.22,"x":1175.96},{"z":5.25,"y":-3274.83,"x":1183.77}]}', 1779067983000.0, 1779067983000.0);

-- Structure for `pr_truck_xp_tablet`
DROP TABLE IF EXISTS `pr_truck_xp_tablet`;
CREATE TABLE `pr_truck_xp_tablet` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lvl_id` int(11) NOT NULL,
  `label` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `xp_value` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `label` (`label`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_truck_xp_tablet`
INSERT INTO `pr_truck_xp_tablet` (`id`, `lvl_id`, `label`, `xp_value`) VALUES
(1, 1, 'Aspira no Asfalto', 3746),
(2, 2, 'Novato', 8941),
(4, 3, 'teste', 8942),
(5, 4, 'Aprendiz de Caminhoneiro', 13746);

-- Structure for `pr_vehicle_config`
DROP TABLE IF EXISTS `pr_vehicle_config`;
CREATE TABLE `pr_vehicle_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `sms` varchar(255) NOT NULL,
  `location` text NOT NULL,
  `start_carreata` text NOT NULL,
  `end_carreata` text NOT NULL,
  `duration` int(11) NOT NULL DEFAULT 0,
  `xp` int(11) NOT NULL DEFAULT 0,
  `xp_engine_on` int(11) NOT NULL DEFAULT 0,
  `xp_owner_in_area` int(11) NOT NULL DEFAULT 0,
  `xp_hood_open` int(11) NOT NULL DEFAULT 0,
  `time` varchar(10) NOT NULL DEFAULT '00:00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_vehicle_config`
INSERT INTO `pr_vehicle_config` (`id`, `name`, `description`, `sms`, `location`, `start_carreata`, `end_carreata`, `duration`, `xp`, `xp_engine_on`, `xp_owner_in_area`, `xp_hood_open`, `time`) VALUES
(1, 'Teste Evento', 'Descriçao de evento!!!', 'Hey Bro cola na quebrada porque tem encontro so maquinas', '[{"x":-719.9761352539063,"y":5772.5166015625,"z":16.94518661499023},{"x":-710.8643798828125,"y":5791.85595703125,"z":16.49596786499023},{"x":-695.2437744140625,"y":5782.3466796875,"z":16.48320960998535},{"x":-691.615234375,"y":5783.6845703125,"z":16.33095741271972},{"x":-688.6180419921875,"y":5784.08447265625,"z":16.33095932006836},{"x":-685.0165405273438,"y":5788.5380859375,"z":16.33095550537109},{"x":-679.9679565429688,"y":5787.61328125,"z":16.33095741271972},{"x":-677.2298583984375,"y":5792.61328125,"z":16.33095550537109},{"x":-672.7528686523438,"y":5799.18310546875,"z":16.33095741271972},{"x":-666.1196899414063,"y":5796.92138671875,"z":16.66209983825683},{"x":-663.2388305664063,"y":5795.98291015625,"z":16.33127784729004},{"x":-673.2571411132813,"y":5772.626953125,"z":17.08023262023925},{"x":-683.06103515625,"y":5775.05322265625,"z":16.33095741271972},{"x":-688.68310546875,"y":5762.33837890625,"z":16.33095741271972},{"x":-709.2307739257813,"y":5771.40966796875,"z":16.33095741271972},{"x":-714.303466796875,"y":5762.73876953125,"z":16.33095741271972},{"x":-722.2413940429688,"y":5765.400390625,"z":17.02355766296386}]', '{}', '{}', 15, 20, 10, 10, 10, '16:03'),
(2, 'tttt', 'asdadadaasda', 'Hey Bro cola na quebrada porque tem encontro so maquinas', '[{"x":-731.716064453125,"y":5778.9052734375,"z":16.98052597045898},{"x":-733.2730712890625,"y":5778.62451171875,"z":16.95618438720703},{"x":-735.0383911132813,"y":5802.38720703125,"z":16.60108184814453},{"x":-738.2841186523438,"y":5804.99951171875,"z":16.57988357543945},{"x":-747.6381225585938,"y":5801.74755859375,"z":16.68118286132812},{"x":-752.98974609375,"y":5802.67919921875,"z":16.69644927978515},{"x":-754.1533203125,"y":5809.1015625,"z":16.604585647583},{"x":-751.22607421875,"y":5818.505859375,"z":16.41993904113769},{"x":-745.9425659179688,"y":5825.82861328125,"z":16.33562850952148},{"x":-738.1722412109375,"y":5825.8583984375,"z":16.36980056762695},{"x":-730.377197265625,"y":5826.1923828125,"z":16.30216979980468},{"x":-724.56494140625,"y":5825.6669921875,"z":16.35882949829101},{"x":-718.5882568359375,"y":5824.26611328125,"z":16.21785736083984},{"x":-714.6885375976563,"y":5824.544921875,"z":16.1872272491455},{"x":-709.172119140625,"y":5828.9443359375,"z":16.02830505371093},{"x":-708.1175537109375,"y":5828.6962890625,"z":16.12979698181152}]', '{}', '{}', 60, 10, 1, 1, 1, '21:00'),
(3, 'Teste 3', 'sadasdasdasd', 'Hey Bro cola na quebrada porque tem encontro so maquinas', '[{"y":5553.50146484375,"x":-741.7667846679688,"z":32.82344055175781},{"y":5538.92236328125,"x":-733.1605834960938,"z":32.94998168945312},{"y":5534.94384765625,"x":-735.8783569335938,"z":32.61659622192383},{"y":5516.41064453125,"x":-767.9815063476563,"z":33.15416717529297},{"y":5517.80712890625,"x":-768.8890991210938,"z":32.60588836669922},{"y":5516.91064453125,"x":-770.505859375,"z":32.62715530395508},{"y":5534.94970703125,"x":-779.4948120117188,"z":32.6041030883789},{"y":5539.61767578125,"x":-781.1798095703125,"z":32.82327270507812},{"y":5557.24267578125,"x":-783.756591796875,"z":32.55254364013672},{"y":5580.8330078125,"x":-783.7678833007813,"z":32.62495040893555},{"y":5592.388671875,"x":-778.9357299804688,"z":32.4856948852539},{"y":5592.0048828125,"x":-775.0093994140625,"z":32.60595321655273},{"y":5596.98876953125,"x":-773.65869140625,"z":32.60595321655273},{"y":5595.72265625,"x":-767.1414794921875,"z":32.50996780395508},{"y":5580.5087890625,"x":-768.4692993164063,"z":32.52481079101562},{"y":5561.1337890625,"x":-768.625244140625,"z":32.4856948852539},{"y":5557.37255859375,"x":-768.5806884765625,"z":32.4857063293457},{"y":5555.55810546875,"x":-768.2271728515625,"z":32.48571395874023},{"y":5554.103515625,"x":-767.4197998046875,"z":32.54697799682617},{"y":5552.8505859375,"x":-766.2887573242188,"z":32.49391937255859},{"y":5552.03759765625,"x":-764.8237915039063,"z":32.5378189086914},{"y":5551.63623046875,"x":-763.3921508789063,"z":32.4856948852539},{"y":5551.53662109375,"x":-750.1228637695313,"z":32.60595321655273}]', '{}', '{}', 15, 10, 1, 1, 1, '20:33'),
(4, 'EEEEE', 'sadasdasdasd', 'Hey Bro cola na quebrada porque tem encontro so maquinas', '[{"z":15.3100004196167,"x":-681.4400024414063,"y":5917.77978515625},{"z":15.39000034332275,"x":-684.1599731445313,"y":5904.669921875},{"z":18.41,"x":-707.97,"y":5904.75},{"z":15.39,"x":-729.65,"y":5932.86},{"z":15.36,"x":-725.42,"y":5970.96},{"z":12.42,"x":-701.89,"y":5997.11},{"z":9.0,"x":-671.7,"y":6012.29},{"z":9.1,"x":-668.56,"y":6012.9},{"z":9.07,"x":-666.79,"y":6012.77},{"z":10.33,"x":-671.86,"y":5999.23},{"z":11.41,"x":-676.11,"y":5987.69},{"z":12.84,"x":-679.3,"y":5972.31},{"z":13.73,"x":-680.33,"y":5961.21},{"z":14.54,"x":-681.09,"y":5947.54}]', '{}', '{}', 90, 10, 1, 1, 1, '21:20');

-- Structure for `pr_vehicle_scenario`
DROP TABLE IF EXISTS `pr_vehicle_scenario`;
CREATE TABLE `pr_vehicle_scenario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event_id` int(11) NOT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_vehicle_event` (`event_id`),
  CONSTRAINT `fk_vehicle_event` FOREIGN KEY (`event_id`) REFERENCES `pr_vehicle_config` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_vehicle_scenario`
INSERT INTO `pr_vehicle_scenario` (`id`, `event_id`, `metadata`) VALUES
(9, 3, '{"items":[{"data":{"distance":80,"hardness":8,"brightness":8,"radius":12,"rgb":{"y":0,"x":255,"z":0}},"coords":{"y":5549.74,"x":-746.3,"heading":0.0,"z":35.18},"label":"Iluminacao","direction":{"y":-3.05,"x":-0.55,"heading":0.0,"z":-2.57},"id":"light_24196506_4011","target":{"y":5546.69,"x":-746.85,"heading":0.0,"z":32.61},"type":"light"},{"data":{"distance":35,"hardness":3,"brightness":8,"radius":12,"rgb":{"y":0,"x":255,"z":0}},"coords":{"y":5548.23,"x":-744.82,"heading":0.0,"z":35.1},"label":"Iluminacao","direction":{"y":-0.45,"x":-3.16,"heading":0.0,"z":-2.49},"id":"light_24315501_5484","target":{"y":5547.78,"x":-747.98,"heading":0.0,"z":32.61},"type":"light"},{"coords":{"y":5541.52,"x":-772.77,"heading":0.0,"z":32.49},"label":"prop_roadcone01b","id":"prop_24375097_8184","model":"prop_roadcone01b","type":"prop"}],"settings":{"afterEndMinutes":1,"keepWhilePlayers":true,"preStartMinutes":15},"type":"scenario"}'),
(14, 4, '{"items":[{"id":"prop_924870_8057","model":"prop_barier_conc_01a","coords":{"z":14.92,"x":-685.43,"heading":0.0,"y":5935.82},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_925418_3954","model":"prop_barier_conc_01a","coords":{"z":14.74,"x":-691.43,"heading":0.0,"y":5935.07},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_925912_1438","model":"prop_barier_conc_01a","coords":{"z":14.72,"x":-696.8,"heading":0.0,"y":5934.58},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_926396_6183","model":"prop_barier_conc_01a","coords":{"z":14.63,"x":-701.51,"heading":0.0,"y":5936.12},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_926928_1403","model":"prop_barier_conc_01a","coords":{"z":14.64,"x":-704.42,"heading":0.0,"y":5937.25},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_927581_3979","model":"prop_barier_conc_01a","coords":{"z":14.54,"x":-705.79,"heading":0.0,"y":5941.3},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_928280_2018","model":"prop_barier_conc_01a","coords":{"z":14.41,"x":-705.15,"heading":0.0,"y":5944.65},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_930614_5478","model":"prop_barier_conc_01a","coords":{"z":14.59,"x":-706.48,"heading":102.0,"y":5947.43},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_931080_6562","model":"prop_barier_conc_01a","coords":{"z":14.6,"x":-706.55,"heading":102.0,"y":5950.12},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_931576_2035","model":"prop_barier_conc_01a","coords":{"z":14.36,"x":-704.76,"heading":102.0,"y":5952.72},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_932830_7890","model":"prop_barier_conc_01a","coords":{"z":13.53,"x":-694.02,"heading":102.0,"y":5958.68},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_933402_6939","model":"prop_barier_conc_01a","coords":{"z":13.3,"x":-694.23,"heading":102.0,"y":5961.79},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_933887_1623","model":"prop_barier_conc_01a","coords":{"z":12.87,"x":-694.04,"heading":102.0,"y":5966.43},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_934398_8972","model":"prop_barier_conc_01a","coords":{"z":12.65,"x":-693.73,"heading":102.0,"y":5971.83},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_934764_5890","model":"prop_barier_conc_01a","coords":{"z":12.59,"x":-690.77,"heading":102.0,"y":5974.05},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_936730_7730","model":"prop_barier_conc_01a","coords":{"z":12.44,"x":-689.32,"heading":183.0,"y":5976.28},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_937201_1140","model":"prop_barier_conc_01a","coords":{"z":12.38,"x":-686.09,"heading":183.0,"y":5977.18},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_937656_7749","model":"prop_barier_conc_01a","coords":{"z":12.41,"x":-680.4,"heading":183.0,"y":5977.11},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_938908_2779","model":"prop_barier_conc_01a","coords":{"z":12.73,"x":-679.53,"heading":282.0,"y":5973.32},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_939271_5736","model":"prop_barier_conc_01a","coords":{"z":13.17,"x":-680.97,"heading":282.0,"y":5968.04},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_939668_7175","model":"prop_barier_conc_01a","coords":{"z":13.54,"x":-681.75,"heading":282.0,"y":5963.19},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_939966_5765","model":"prop_barier_conc_01a","coords":{"z":13.84,"x":-681.51,"heading":282.0,"y":5958.78},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_940351_3731","model":"prop_barier_conc_01a","coords":{"z":14.23,"x":-682.82,"heading":282.0,"y":5952.99},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_940611_9633","model":"prop_barier_conc_01a","coords":{"z":14.36,"x":-683.19,"heading":282.0,"y":5950.67},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_940988_6265","model":"prop_barier_conc_01a","coords":{"z":14.56,"x":-684.4,"heading":282.0,"y":5947.27},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_941392_9697","model":"prop_barier_conc_01a","coords":{"z":14.72,"x":-684.14,"heading":282.0,"y":5943.21},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_941793_2489","model":"prop_barier_conc_01a","coords":{"z":14.85,"x":-684.16,"heading":282.0,"y":5939.19},"label":"prop_barier_conc_01a","type":"prop"},{"id":"prop_942112_2829","model":"prop_barier_conc_01a","coords":{"z":14.89,"x":-683.41,"heading":282.0,"y":5937.07},"label":"prop_barier_conc_01a","type":"prop"},{"secondCoords":{"z":13.84,"x":-696.17,"heading":0.0,"y":5950.03},"type":"light","initalCoords":{"z":19.03,"x":-695.32,"heading":0.0,"y":5959.3},"label":"Iluminacao","data":{"distance":35,"brightness":1,"rgb":{"z":255,"x":0,"y":180},"radius":30,"hardness":1},"id":"light_1115570_4176","coords":{"z":19.03,"x":-695.32,"heading":0.0,"y":5959.3},"target":{"z":13.84,"x":-696.17,"heading":0.0,"y":5950.03},"direction":{"z":-5.19,"x":-0.85,"heading":0.0,"y":-9.27}},{"id":"npc_1153878_1275","model":"g_f_y_vagos_01","coords":{"z":13.93,"x":-688.9,"heading":0.0,"y":5954.66},"label":"Vagos feminino","docs":"https://docs.fivem.net/peds/g_f_y_vagos_01.webp","type":"npc","animation":"anim@amb@nightclub@dancers@crowddance_facedj@hi_intensity|hi_dance_facedj_09_v2_male^5"},{"id":"npc_1164626_7043","model":"g_f_y_vagos_01","coords":{"z":14.09,"x":-685.93,"heading":0.0,"y":5954.65},"label":"Vagos feminino","docs":"https://docs.fivem.net/peds/g_f_y_vagos_01.webp","type":"npc","animation":"anim@amb@nightclub@dancers@crowddance_facedj@hi_intensity|hi_dance_facedj_09_v2_male^5"},{"id":"npc_1169698_8986","model":"g_f_y_vagos_01","coords":{"z":14.31,"x":-687.13,"heading":0.0,"y":5949.28},"label":"Vagos feminino","docs":"https://docs.fivem.net/peds/g_f_y_vagos_01.webp","type":"npc","animation":"anim@amb@nightclub@dancers@crowddance_facedj@hi_intensity|hi_dance_facedj_09_v2_male^5"}],"type":"scenario","settings":{"preStartMinutes":15,"keepWhilePlayers":true,"afterEndMinutes":10}}');

-- Structure for `pr_vehicle_sounds`
DROP TABLE IF EXISTS `pr_vehicle_sounds`;
CREATE TABLE `pr_vehicle_sounds` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(50) NOT NULL,
  `data` longtext NOT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plate` (`plate`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4;

-- Data for `pr_vehicle_sounds`
INSERT INTO `pr_vehicle_sounds` (`id`, `plate`, `data`, `created`) VALUES
(1, '29ZQA381', '[]', 1779408979000.0),
(2, '9TT664RY', '[{"model":"modulotaramps1600","label":"Módulo Taramps 1600","id":"9TT664RY:modulotaramps1600:1779405889:3302","bone":"chassis","oy":-1.63265073299407,"rx":0.0,"ry":0.0,"rz":0.0,"oz":0.66026830673217,"installedBy":"ETK100KY","ox":0.02874471805989,"installedAt":1779405889},{"model":"arts_dvddgv01","label":"DVD","id":"9TT664RY:arts_dvddgv01:1779407443:2492","bone":"chassis","installedBy":"ETK100KY","rx":-0.05436065047979,"ry":0.01888227462768,"rz":-0.00111389160156,"oz":0.49988934397697,"oy":0.43780696392059,"ox":0.00338765792548,"installedAt":1779407443},{"model":"fueltechjeff","label":"Fuel Tech","id":"9TT664RY:fueltechjeff:1779407750:9812","bone":"chassis","installedBy":"ETK100KY","rx":0.96667838096618,"ry":0.38441133499145,"rz":-48.29717254638672,"oz":0.4044325351715,"oy":0.31153950095176,"ox":0.2956214249134,"installedAt":1779407750}]', 1779407750000.0),
(8, '8GH209YL', '[{"installedBy":"ETK100KY","rz":-13.26615905761718,"id":"8GH209YL:fueltechjeff:1779409110:2088","bone":"chassis","label":"Fuel Tech","installedAt":1779409110,"rx":-19.53580474853515,"ry":-1.2909607887268,"oy":0.13630287349224,"ox":0.06295609474182,"oz":0.3385334610939,"model":"fueltechjeff"},{"installedBy":"ETK100KY","rz":0.0,"id":"8GH209YL:ts400x4:1779409753:6444","bone":"chassis","label":"Módulo TS400x4","installedAt":1779409753,"rx":-0.00288230925798,"ry":-0.00048542022705,"oy":-1.06950104236602,"ox":-0.02335840463638,"oz":0.67734587192535,"model":"ts400x4"},{"installedBy":"ETK100KY","rz":-0.00001525878906,"id":"8GH209YL:garrafanitro:1779413360:5869","bone":"chassis","label":"Garrafa Nitro","installedAt":1779413360,"rx":0.0,"ry":0.0,"oy":-1.71876096725463,"ox":-0.28193858265876,"oz":0.34310308098793,"model":"garrafanitro"},{"installedBy":"ETK100KY","rz":-0.00001525878906,"id":"8GH209YL:garrafanitro:1779413387:4742","bone":"chassis","label":"Garrafa Nitro","installedAt":1779413387,"rx":0.0,"ry":0.0,"oy":-1.71875250339508,"ox":0.07212784141302,"oz":0.34310483932495,"model":"garrafanitro"},{"installedBy":"ETK100KY","rz":-0.00001525878906,"id":"8GH209YL:garrafanitro:1779413408:7924","bone":"chassis","label":"Garrafa Nitro","installedAt":1779413408,"rx":0.0,"ry":0.0,"oy":-1.71873307228088,"ox":0.25399807095527,"oz":0.34310433268547,"model":"garrafanitro"},{"installedBy":"ETK100KY","rz":0.0,"id":"8GH209YL:garrafanitro:1779414535:7523","bone":"chassis","ry":2.384185791015625e-7,"installedAt":1779414535,"rx":-5.21540641784668e-8,"model":"garrafanitro","oy":-1.72721755504608,"ox":-0.10897283256053,"oz":0.34542745351791,"label":"Garrafa Nitro"}]', 1779414535000.0),
(35, '69ZVW517', '[{"bone":"boot","id":"69ZVW517:arts_sele_asd:1780181118:3858","installedAt":1780181118,"installedBy":"ETK100KY","model":"arts_sele_asd","label":"Caixa 2x15\\"","rz":-0.00447845458984,"ry":-89.44309997558594,"ox":0.30329200625419,"oy":0.49705564975738,"oz":0.52303808927536,"rx":-90.00114440917969},{"bone":"boot","id":"69ZVW517:arts_sele_asd:1780181172:4442","installedAt":1780181172,"installedBy":"ETK100KY","model":"arts_sele_asd","label":"Caixa 2x15\\"","rz":-0.0196533203125,"ry":88.55464172363281,"ox":-0.30635237693786,"oy":0.49525654315948,"oz":0.51746827363967,"rx":-89.99993896484375}]', 1780181172000.0),
(46, '84ZYD329', '[]', 1780253282000.0);

-- Structure for `pr_vehicle_xp`
DROP TABLE IF EXISTS `pr_vehicle_xp`;
CREATE TABLE `pr_vehicle_xp` (
  `plate` varchar(50) NOT NULL,
  `exp` int(11) NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 0,
  `voted` int(11) NOT NULL DEFAULT 0,
  `text` varchar(255) NOT NULL DEFAULT '0',
  PRIMARY KEY (`plate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `pr_vehicle_xp`
INSERT INTO `pr_vehicle_xp` (`plate`, `exp`, `points`, `voted`, `text`) VALUES
('00RRJ375', 750, 750, 0, '0'),
('02PPL070', 750, 750, 0, '0'),
('27AXT901', 750, 750, 0, '0'),
('62HZZ196', 750, 750, 0, '0'),
('63MVT091', 750, 750, 0, '0'),
('65WYY328', 750, 750, 0, '0'),
('67KUU262', 750, 750, 0, '0'),
('8GH209YL', 679, 779, 2, '0');

-- Structure for `pr_vehiclekeys`
DROP TABLE IF EXISTS `pr_vehiclekeys`;
CREATE TABLE `pr_vehiclekeys` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Identifier do player (citizenid/identifier)',
  `plate` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Placa do veículo (sem espaços)',
  `vehicle_model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Desconhecido' COMMENT 'Nome/modelo do veículo',
  `key_type` enum('permanent','temporary','onetime') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'permanent',
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Metadados extras da chave',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `sound` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Toque de tranca desta chave',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_citizen_plate` (`citizenid`,`plate`),
  KEY `idx_citizenid` (`citizenid`),
  KEY `idx_plate` (`plate`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `pr_vehiclekeys`
INSERT INTO `pr_vehiclekeys` (`id`, `citizenid`, `plate`, `vehicle_model`, `key_type`, `metadata`, `created_at`, `updated_at`, `sound`) VALUES
(1, 'ETK100KY', '68LEF814', 'Admin', 'permanent', NULL, 1775526290000.0, 1775526290000.0, NULL),
(2, 'ETK100KY', '06SRV267', 'Admin', 'permanent', NULL, 1775527407000.0, 1775530004000.0, 'song/tranca_2.ogg');

-- Structure for `properties`
DROP TABLE IF EXISTS `properties`;
CREATE TABLE `properties` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `property_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `price` int(11) NOT NULL DEFAULT 0,
  `owner` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `interior` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keyholders` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT json_object(),
  `rent_interval` int(11) DEFAULT NULL,
  `interact_options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT json_object(),
  `stash_options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT json_object(),
  `garage` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `owner` (`owner`),
  CONSTRAINT `properties_ibfk_1` FOREIGN KEY (`owner`) REFERENCES `players` (`citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `properties_decorations`
DROP TABLE IF EXISTS `properties_decorations`;
CREATE TABLE `properties_decorations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `property_id` int(11) NOT NULL,
  `model` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `rotation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id`),
  KEY `property_id` (`property_id`),
  CONSTRAINT `properties_decorations_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `ps_banking_accounts`
DROP TABLE IF EXISTS `ps_banking_accounts`;
CREATE TABLE `ps_banking_accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `balance` bigint(20) NOT NULL,
  `holder` varchar(255) NOT NULL,
  `cardNumber` varchar(255) NOT NULL,
  `users` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `owner` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8;

-- Data for `ps_banking_accounts`
INSERT INTO `ps_banking_accounts` (`id`, `balance`, `holder`, `cardNumber`, `users`, `owner`) VALUES
(1, 0, 'police', '3238 5446 3207 1045', '[]', '[]'),
(3, 20000, 'government', '7296 3094 3111 7288', '[]', '[]'),
(4, 0, 'coco_teimoso', '5817 7949 6899 1901', '[]', '[]'),
(5, 0, 'Pierre Moraes', '7843850212991164', '[]', '{"identifier":"ETK100KY","name":"Pierre Mkz","accountType":"savings"}'),
(6, 0, 'firefighter', '1463 8754 4417 5713', '[]', '[]'),
(9, 0, 'teste_mei', '2331 1011 9424 7603', '[]', '[]');

-- Structure for `ps_banking_bills`
DROP TABLE IF EXISTS `ps_banking_bills`;
CREATE TABLE `ps_banking_bills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  `type` varchar(50) NOT NULL,
  `amount` decimal(20,2) NOT NULL,
  `date` date NOT NULL,
  `isPaid` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Structure for `ps_banking_transactions`
DROP TABLE IF EXISTS `ps_banking_transactions`;
CREATE TABLE `ps_banking_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  `type` varchar(50) NOT NULL,
  `amount` decimal(20,2) NOT NULL,
  `date` date NOT NULL,
  `isIncome` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;

-- Data for `ps_banking_transactions`
INSERT INTO `ps_banking_transactions` (`id`, `identifier`, `description`, `type`, `amount`, `date`, `isIncome`) VALUES
(1, 'ETK100KY', 'Transaction', 'bank', '5000.00', 1781924400000.0, 1),
(2, 'ETK100KY', 'Transaction', 'bank', '999999893199.00', 1781924400000.0, 1),
(3, 'ETK100KY', 'Transaction', 'bank', '7745935700.00', 1782097200000.0, 1),
(4, 'ETK100KY', 'Transaction', 'bank', '723395057.00', 1782097200000.0, 1),
(5, 'ETK100KY', 'Transaction', 'bank', '446790114.00', 1782097200000.0, 1),
(6, 'ETK100KY', 'Transaction', 'bank', '991083731571.00', 1782097200000.0, 1);

-- Structure for `pug_atm`
DROP TABLE IF EXISTS `pug_atm`;
CREATE TABLE `pug_atm` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `settings` text DEFAULT '[]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `pug_atm`
INSERT INTO `pug_atm` (`id`, `settings`) VALUES
(1, '                {"rewardType":"cash","minMoney":"250","cooldown":"30","moneyReward":true,"maxMoney":"1500","rewardItems":[{"maxAmount":"1","minAmount":"1","chance":"10","itemName":"BANKCARD"},{"maxAmount":"40","minAmount":"10","chance":"60","itemName":"STACKSOFCASH"},{"maxAmount":"55","minAmount":"30","chance":"70","itemName":"BANDSOFNOTES"}],"atmRobberyPoliceRequired":"3","requiredItems":[{"chance":"50","itemName":"DRILL","amount":"1"},{"chance":"100","itemName":"UNMARKEDSIMCARD","amount":"1"}],"robberyMethod":"rope","minigameOption":"maze","nightOnly":true}\n            ');

-- Structure for `pug_banktruck`
DROP TABLE IF EXISTS `pug_banktruck`;
CREATE TABLE `pug_banktruck` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `settings` text DEFAULT '[]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `pug_banktruck`
INSERT INTO `pug_banktruck` (`id`, `settings`) VALUES
(1, '                {"rewardMoney":[],"bankTruckLootCooldown":10,"bankTruckRestartCooldown":30,"initiatingStartingPoint":[],"miniGame":"inspired-thermite","policeRequired":1,"securityLevel":0,"dynamicSpawnLocations":true,"guardsShootOption":true,"rewardItem":[{"chance":100,"minAmount":200,"maxAmount":500,"name":"BANDSOFNOTES"},{"chance":100,"minAmount":50,"maxAmount":200,"name":"STACKSOFCASH"}],"otherRobberiesCooldown":{"cooldownTime":35,"enabled":true},"spawnLocations":[{"vector":[1208.77,2705.67,37.61],"heading":174},{"vector":[241.96,193.21,104.69],"heading":66},{"vector":[-1238,-874.66,12.1],"heading":128}],"BankTruckpoliceRequired":5,"bankTruckCooldown":70,"requiredItem":[{"quantityNeeded":1,"chanceToLose":100,"name":"BANKCARD"}],"lockBankTruck":true}\n            ');

-- Structure for `pug_heist`
DROP TABLE IF EXISTS `pug_heist`;
CREATE TABLE `pug_heist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `heist_name` varchar(50) NOT NULL,
  `stages` mediumtext DEFAULT '[]',
  `settings` text DEFAULT '[]',
  PRIMARY KEY (`id`),
  UNIQUE KEY `heist_name` (`heist_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `pug_sellitems`
DROP TABLE IF EXISTS `pug_sellitems`;
CREATE TABLE `pug_sellitems` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `settings` text DEFAULT '[]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- Data for `pug_sellitems`
INSERT INTO `pug_sellitems` (`id`, `settings`) VALUES
(1, '                {"targets":[{"pedCoords":"1211.88, 1858.16, 77.97","sellAllItems":true,"targetText":"Trade Vile","sellItem":true,"targetVector":"1211.57, 1857.23, 79.04","animation":"8","sendAlert":true,"requireQuantity":true,"propHeading":"0.00","propName":"","playerHeading":"216.00","sellItems":[{"rewardMoneyMin":"0","rewardItems":[{"rewardItemMin":"2","rewardItemName":"C4","rewardItemChance":"100","rewardItemMax":"5"}],"delayReward":true,"quantity":"5","rewardMoneyType":"cash","itemName":"HUMANECO2","rewardDelayTime":"10","rewardMoneyMax":"0"}]}]}\n            ');

-- Structure for `qb_propplacing`
DROP TABLE IF EXISTS `qb_propplacing`;
CREATE TABLE `qb_propplacing` (
  `id` varchar(50) DEFAULT NULL,
  `model` int(11) DEFAULT NULL,
  `in_vehicle` tinyint(1) DEFAULT 0,
  `vehicle_plate` varchar(50) DEFAULT NULL,
  `vehicle_offset_x` float DEFAULT 0,
  `vehicle_offset_y` float DEFAULT 0,
  `vehicle_offset_z` float DEFAULT 0,
  `vehicle_offset_h` float DEFAULT 0,
  `item` varchar(50) DEFAULT NULL,
  `x` float DEFAULT NULL,
  `y` float DEFAULT NULL,
  `z` float DEFAULT NULL,
  `heading` float DEFAULT NULL,
  `citizen` varchar(50) DEFAULT NULL,
  `metadata` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `qf_graffiti`
DROP TABLE IF EXISTS `qf_graffiti`;
CREATE TABLE `qf_graffiti` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL DEFAULT 'project',
  `owner` varchar(72) DEFAULT NULL,
  `creator` varchar(50) DEFAULT NULL,
  `name` longtext DEFAULT NULL,
  `last_edited` varchar(50) DEFAULT NULL,
  `created` varchar(50) DEFAULT NULL,
  `canvas` longtext DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `Graffiti_id` int(11) DEFAULT NULL,
  `image_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_type` (`type`),
  KEY `idx_owner` (`owner`),
  KEY `idx_creator` (`creator`),
  KEY `idx_graffiti_id` (`Graffiti_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Data for `qf_graffiti`
INSERT INTO `qf_graffiti` (`id`, `type`, `owner`, `creator`, `name`, `last_edited`, `created`, `canvas`, `data`, `Graffiti_id`, `image_id`) VALUES
(1, 'project', 'ETK100KY', NULL, 'Teste Grafite', '23/05/2026', NULL, NULL, NULL, NULL, NULL);

-- Structure for `race_tracks`
DROP TABLE IF EXISTS `race_tracks`;
CREATE TABLE `race_tracks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `checkpoints` text DEFAULT NULL,
  `metadata` text DEFAULT NULL,
  `creatorid` varchar(50) DEFAULT NULL,
  `creatorname` varchar(50) DEFAULT NULL,
  `distance` int(11) DEFAULT NULL,
  `raceid` varchar(50) DEFAULT NULL,
  `access` text DEFAULT NULL,
  `curated` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `raceid` (`raceid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8;

-- Data for `race_tracks`
INSERT INTO `race_tracks` (`id`, `name`, `checkpoints`, `metadata`, `creatorid`, `creatorname`, `distance`, `raceid`, `access`, `curated`) VALUES
(41, 'Elysian', '[{"offset":{"right":{"x":181.15985107421876,"z":5.40758514404296,"y":-3009.4013671875},"left":{"x":203.15435791015626,"z":5.45968914031982,"y":-3009.89111328125}},"coords":{"x":192.1571044921875,"z":5.43363714218139,"y":-3009.646240234375}},{"offset":{"right":{"x":163.58200073242188,"z":5.27955627441406,"y":-3114.1845703125},"left":{"x":191.57095336914063,"z":5.27972698211669,"y":-3113.3984375}},"coords":{"x":177.57647705078126,"z":5.27964162826538,"y":-3113.79150390625}},{"offset":{"right":{"x":162.92498779296876,"z":5.280686378479,"y":-3243.04296875},"left":{"x":190.92404174804688,"z":5.28138065338134,"y":-3242.8125}},"coords":{"x":176.9245147705078,"z":5.28103351593017,"y":-3242.927734375}},{"offset":{"right":{"x":222.17843627929688,"z":5.31390762329101,"y":-3336.1171875},"left":{"x":222.85586547851566,"z":5.65613365173339,"y":-3320.13525390625}},"coords":{"x":222.51715087890626,"z":5.4850206375122,"y":-3328.126220703125}},{"offset":{"right":{"x":303.6312255859375,"z":4.07163667678833,"y":-3266.755126953125},"left":{"x":263.8367309570313,"z":6.65055227279663,"y":-3263.633544921875}},"coords":{"x":283.7339782714844,"z":5.36109447479248,"y":-3265.1943359375}},{"offset":{"right":{"x":311.6166076660156,"z":5.53333759307861,"y":-3052.705322265625},"left":{"x":285.6551208496094,"z":5.59668350219726,"y":-3054.118408203125}},"coords":{"x":298.6358642578125,"z":5.56501054763793,"y":-3053.411865234375}},{"offset":{"right":{"x":311.6123352050781,"z":5.70897102355957,"y":-2852.6396484375},"left":{"x":285.0413513183594,"z":5.69374752044677,"y":-2861.47021484375}},"coords":{"x":298.32684326171877,"z":5.70135927200317,"y":-2857.054931640625}},{"offset":{"right":{"x":239.22425842285157,"z":5.68052816390991,"y":-2800.593505859375},"left":{"x":260.7420349121094,"z":5.702157497406,"y":-2815.187744140625}},"coords":{"x":249.98313903808598,"z":5.69134283065795,"y":-2807.890625}},{"offset":{"right":{"x":214.3609161376953,"z":5.70750474929809,"y":-2878.798583984375},"left":{"x":243.13877868652345,"z":5.57682657241821,"y":-2887.273193359375}},"coords":{"x":228.74984741210938,"z":5.64216566085815,"y":-2883.035888671875}},{"offset":{"right":{"x":183.5851593017578,"z":5.34761714935302,"y":-2973.802001953125},"left":{"x":212.44078063964845,"z":5.88906192779541,"y":-2981.990966796875}},"coords":{"x":198.01296997070313,"z":5.61833953857421,"y":-2977.896484375}}]', '{"description":"No locals to bother you down here. Short circuit", "raceType":"circuit_only"}', 'CITIZENID', 'Coffee', 1045, 'CW-7666', '{}', 1),
(42, 'Cop Blocked', '[{"coords":{"x":-52.340576171875,"y":-254.4996795654297,"z":45.27838516235351},"offset":{"right":{"x":-59.57617568969726,"y":-272.0677490234375,"z":45.18244934082031},"left":{"x":-45.10497665405273,"y":-236.93161010742188,"z":45.37432098388672}}},{"coords":{"x":92.44344329833985,"y":-308.3395690917969,"z":45.82535934448242},"offset":{"right":{"x":87.71641540527344,"y":-322.5751953125,"z":45.78256225585937},"left":{"x":97.17047119140624,"y":-294.10394287109377,"z":45.86815643310547}}},{"coords":{"x":220.2377471923828,"y":-353.2974548339844,"z":43.72373962402344},"offset":{"right":{"x":215.26016235351569,"y":-367.4474182128906,"z":43.67737579345703},"left":{"x":225.21533203125,"y":-339.1474914550781,"z":43.77010345458984}}},{"coords":{"x":434.8890075683594,"y":-369.8930969238281,"z":46.63096618652344},"offset":{"right":{"x":445.4563293457031,"y":-381.9068298339844,"z":46.58695602416992},"left":{"x":424.3216857910156,"y":-357.8793640136719,"z":46.67497634887695}}},{"coords":{"x":674.4837036132813,"y":-388.93560791015627,"z":41.22829818725586},"offset":{"right":{"x":681.6497802734375,"y":-397.2798156738281,"z":41.37491607666015},"left":{"x":667.317626953125,"y":-380.5914001464844,"z":41.08168029785156}}},{"coords":{"x":709.2294921875,"y":-373.5025939941406,"z":41.29356384277344},"offset":{"right":{"x":713.5905151367188,"y":-385.74517822265627,"z":40.97649765014648},"left":{"x":704.8684692382813,"y":-361.260009765625,"z":41.61063003540039}}},{"coords":{"x":774.9202880859375,"y":-348.205078125,"z":48.19004440307617},"offset":{"right":{"x":779.3623046875,"y":-361.4795227050781,"z":47.94928741455078},"left":{"x":770.478271484375,"y":-334.9306335449219,"z":48.43080139160156}}},{"coords":{"x":947.6083984375,"y":-312.1497192382813,"z":66.55909729003906},"offset":{"right":{"x":958.8895874023438,"y":-320.4372863769531,"z":66.33312225341797},"left":{"x":936.3272094726564,"y":-303.8621520996094,"z":66.78507232666016}}},{"coords":{"x":1010.8661499023438,"y":-189.2675323486328,"z":70.17040252685547},"offset":{"right":{"x":1026.255126953125,"y":-174.9826812744141,"z":69.82213592529297},"left":{"x":995.4771728515624,"y":-203.55238342285157,"z":70.51866912841797}}},{"coords":{"x":936.9588623046876,"y":-144.921142578125,"z":74.34542846679688},"offset":{"right":{"x":945.0501098632813,"y":-129.97019958496098,"z":74.38632202148438},"left":{"x":928.8676147460938,"y":-159.8720855712891,"z":74.30453491210938}}},{"coords":{"x":835.392333984375,"y":-80.7162094116211,"z":80.15900421142578},"offset":{"right":{"x":845.0849609375,"y":-66.75006866455078,"z":80.17166900634766},"left":{"x":825.69970703125,"y":-94.6823501586914,"z":80.1463394165039}}},{"coords":{"x":714.3644409179688,"y":-2.98843121528625,"z":83.4005355834961},"offset":{"right":{"x":726.5390625,"y":11.59783458709716,"z":83.26177978515625},"left":{"x":702.1898193359375,"y":-17.57469749450683,"z":83.53929138183594}}},{"coords":{"x":475.57135009765627,"y":6.85476112365722,"z":86.1971435546875},"offset":{"right":{"x":459.230224609375,"y":19.99349594116211,"z":87.35513305664063},"left":{"x":491.9124755859375,"y":-6.28397274017334,"z":85.03915405273438}}},{"coords":{"x":340.6079711914063,"y":-103.55077362060549,"z":67.06570434570313},"offset":{"right":{"x":344.4402770996094,"y":-85.96365356445313,"z":67.14834594726563},"left":{"x":336.7756652832031,"y":-121.1378936767578,"z":66.98306274414063}}},{"coords":{"x":241.789291381836,"y":-67.8154296875,"z":69.22379302978516},"offset":{"right":{"x":246.367431640625,"y":-54.59113693237305,"z":68.82526397705078},"left":{"x":237.21115112304688,"y":-81.03971862792969,"z":69.62232208251953}}},{"coords":{"x":139.30531311035157,"y":-30.49337768554687,"z":67.125732421875},"offset":{"right":{"x":143.55392456054688,"y":-17.15555000305175,"z":66.89836883544922},"left":{"x":135.05670166015626,"y":-43.83120727539062,"z":67.35309600830078}}},{"coords":{"x":27.08864593505859,"y":8.11531543731689,"z":69.66206359863281},"offset":{"right":{"x":31.94835472106933,"y":21.24244308471679,"z":69.41336059570313},"left":{"x":22.22893714904785,"y":-5.01181125640869,"z":69.9107666015625}}},{"coords":{"x":-50.02418518066406,"y":16.54994201660156,"z":71.70174407958985},"offset":{"right":{"x":-62.20967483520508,"y":26.91838264465332,"z":71.79814147949219},"left":{"x":-37.83869552612305,"y":6.1815013885498,"z":71.6053466796875}}},{"coords":{"x":-74.2797622680664,"y":-88.04427337646485,"z":57.37857437133789},"offset":{"right":{"x":-87.15961456298828,"y":-82.55711364746094,"z":57.35347747802734},"left":{"x":-61.39990997314453,"y":-93.53143310546877,"z":57.40367126464844}}},{"coords":{"x":-99.25440216064452,"y":-209.050048828125,"z":44.6744155883789},"offset":{"right":{"x":-115.97314453125,"y":-202.3842926025391,"z":44.90129470825195},"left":{"x":-82.53565979003906,"y":-215.71580505371098,"z":44.44753646850586}}}]', '{"description":"Fly across Hawick in this medium circuit", "raceType":"circuit_only"}', 'CITIZENID', 'Coffee', 2578, 'CW-3232', '{}', 1),
(43, 'Oil Fields', '[{"offset":{"left":{"x":1921.7457275390626,"y":-965.1456909179688,"z":78.92194366455078},"right":{"x":1911.3773193359376,"y":-952.9600219726563,"z":78.84455108642578}},"coords":{"x":1916.5615234375,"y":-959.0528564453125,"z":78.88324737548828}},{"offset":{"left":{"x":1857.3009033203126,"y":-1035.27685546875,"z":78.9571762084961},"right":{"x":1843.2991943359376,"y":-1027.535400390625,"z":78.8052749633789}},"coords":{"x":1850.300048828125,"y":-1031.4061279296876,"z":78.8812255859375}},{"offset":{"left":{"x":1723.8350830078126,"y":-1302.1593017578126,"z":85.46202087402344},"right":{"x":1715.1278076171876,"y":-1288.7369384765626,"z":85.30499267578125}},"coords":{"x":1719.4814453125,"y":-1295.4481201171876,"z":85.38350677490235}},{"offset":{"left":{"x":1581.508544921875,"y":-1415.2469482421876,"z":79.5208511352539},"right":{"x":1569.734130859375,"y":-1404.4139404296876,"z":79.41463470458985}},"coords":{"x":1575.621337890625,"y":-1409.8304443359376,"z":79.46774291992188}},{"offset":{"left":{"x":1408.17529296875,"y":-1562.08349609375,"z":56.74676132202148},"right":{"x":1398.6005859375,"y":-1549.2646484375,"z":56.76100540161133}},"coords":{"x":1403.387939453125,"y":-1555.674072265625,"z":56.7538833618164}},{"offset":{"left":{"x":1397.223388671875,"y":-1679.0247802734376,"z":61.42361068725586},"right":{"x":1368.575439453125,"y":-1693.2415771484376,"z":60.33577346801758}},"coords":{"x":1382.8994140625,"y":-1686.1331787109376,"z":60.87969207763672}},{"offset":{"left":{"x":1441.968994140625,"y":-1871.516357421875,"z":71.7821273803711},"right":{"x":1410.099365234375,"y":-1868.89111328125,"z":70.58490753173828}},"coords":{"x":1426.0341796875,"y":-1870.2037353515626,"z":71.18351745605469}},{"offset":{"left":{"x":1321.0855712890626,"y":-2035.7681884765626,"z":46.29645538330078},"right":{"x":1310.5316162109376,"y":-2009.8372802734376,"z":46.74478149414062}},"coords":{"x":1315.80859375,"y":-2022.802734375,"z":46.5206184387207}},{"offset":{"left":{"x":1298.4227294921876,"y":-2160.6064453125,"z":48.3809585571289},"right":{"x":1261.8687744140626,"y":-2170.9892578125,"z":48.29378509521484}},"coords":{"x":1280.145751953125,"y":-2165.7978515625,"z":48.33737182617187}},{"offset":{"left":{"x":1300.618408203125,"y":-2490.0302734375,"z":46.23427581787109},"right":{"x":1277.981689453125,"y":-2470.35888671875,"z":47.01488494873047}},"coords":{"x":1289.300048828125,"y":-2480.194580078125,"z":46.62458038330078}},{"offset":{"left":{"x":1219.9039306640626,"y":-2554.048095703125,"z":37.95227432250976},"right":{"x":1205.5845947265626,"y":-2525.437744140625,"z":38.5789909362793}},"coords":{"x":1212.7442626953126,"y":-2539.742919921875,"z":38.26563262939453}},{"offset":{"left":{"x":1204.7398681640626,"y":-2587.668212890625,"z":38.84534072875976},"right":{"x":1191.5963134765626,"y":-2599.959228515625,"z":38.4259147644043}},"coords":{"x":1198.1680908203126,"y":-2593.813720703125,"z":38.63562774658203}},{"offset":{"left":{"x":1287.6092529296876,"y":-2590.04345703125,"z":46.05852127075195},"right":{"x":1293.3780517578126,"y":-2607.0927734375,"z":45.83569717407226}},"coords":{"x":1290.49365234375,"y":-2598.568115234375,"z":45.94710922241211}},{"offset":{"left":{"x":1474.85888671875,"y":-2577.89501953125,"z":48.62173461914062},"right":{"x":1473.4169921875,"y":-2595.8369140625,"z":48.58549499511719}},"coords":{"x":1474.137939453125,"y":-2586.865966796875,"z":48.6036148071289}},{"offset":{"left":{"x":1614.07373046875,"y":-2527.820068359375,"z":70.39791870117188},"right":{"x":1615.933837890625,"y":-2545.721435546875,"z":70.12693786621094}},"coords":{"x":1615.0037841796876,"y":-2536.770751953125,"z":70.2624282836914}},{"offset":{"left":{"x":1637.870849609375,"y":-2465.951171875,"z":85.03759002685547},"right":{"x":1656.103271484375,"y":-2457.73291015625,"z":84.83441925048828}},"coords":{"x":1646.987060546875,"y":-2461.842041015625,"z":84.93600463867188}},{"offset":{"left":{"x":1651.661865234375,"y":-2374.65087890625,"z":95.50850677490235},"right":{"x":1659.597412109375,"y":-2393.00537109375,"z":95.12383270263672}},"coords":{"x":1655.629638671875,"y":-2383.828125,"z":95.31616973876953}},{"offset":{"left":{"x":1660.17236328125,"y":-2242.2587890625,"z":110.48942565917969},"right":{"x":1677.0576171875,"y":-2231.54052734375,"z":110.37687683105469}},"coords":{"x":1668.614990234375,"y":-2236.899658203125,"z":110.43315124511719}},{"offset":{"left":{"x":1643.15673828125,"y":-2182.4423828125,"z":108.1628646850586},"right":{"x":1663.006591796875,"y":-2184.88720703125,"z":108.07466888427735}},"coords":{"x":1653.0816650390626,"y":-2183.664794921875,"z":108.11876678466797}},{"offset":{"left":{"x":1668.9849853515626,"y":-2125.289306640625,"z":107.3171157836914},"right":{"x":1685.6710205078126,"y":-2136.313232421875,"z":107.1130599975586}},"coords":{"x":1677.3280029296876,"y":-2130.80126953125,"z":107.215087890625}},{"offset":{"left":{"x":1704.851806640625,"y":-2035.1514892578126,"z":109.71421813964844},"right":{"x":1724.734375,"y":-2033.0086669921876,"z":109.41288757324219}},"coords":{"x":1714.7930908203126,"y":-2034.080078125,"z":109.56355285644531}},{"offset":{"left":{"x":1724.115966796875,"y":-1934.779052734375,"z":116.56684875488281},"right":{"x":1738.9716796875,"y":-1948.169189453125,"z":116.4354248046875}},"coords":{"x":1731.5438232421876,"y":-1941.47412109375,"z":116.50113677978516}},{"offset":{"left":{"x":1727.021484375,"y":-1856.69970703125,"z":114.59398651123047},"right":{"x":1739.813232421875,"y":-1844.037353515625,"z":114.40775299072266}},"coords":{"x":1733.4173583984376,"y":-1850.3685302734376,"z":114.50086975097656}},{"offset":{"left":{"x":1749.5191650390626,"y":-1724.7320556640626,"z":116.83601379394531},"right":{"x":1756.8944091796876,"y":-1738.9266357421876,"z":116.49278259277344}},"coords":{"x":1753.206787109375,"y":-1731.829345703125,"z":116.66439819335938}},{"offset":{"left":{"x":1783.052734375,"y":-1576.3099365234376,"z":114.90847778320313},"right":{"x":1798.60400390625,"y":-1572.5635986328126,"z":114.55335998535156}},"coords":{"x":1790.828369140625,"y":-1574.436767578125,"z":114.73091888427735}},{"offset":{"left":{"x":1816.4461669921876,"y":-1441.6431884765626,"z":121.87100219726563},"right":{"x":1828.3360595703126,"y":-1452.3492431640626,"z":121.76425170898438}},"coords":{"x":1822.39111328125,"y":-1446.9962158203126,"z":121.817626953125}},{"offset":{"left":{"x":1902.969970703125,"y":-1309.09912109375,"z":132.86131286621095},"right":{"x":1922.72607421875,"y":-1312.192626953125,"z":133.2161102294922}},"coords":{"x":1912.8480224609376,"y":-1310.6458740234376,"z":133.03871154785157}},{"offset":{"left":{"x":1893.434814453125,"y":-1224.3486328125,"z":120.21672058105469},"right":{"x":1911.176513671875,"y":-1227.370361328125,"z":119.90072631835938}},"coords":{"x":1902.3056640625,"y":-1225.8594970703126,"z":120.05872344970703}},{"offset":{"left":{"x":1931.357421875,"y":-1094.519775390625,"z":96.63494873046875},"right":{"x":1949.085693359375,"y":-1097.6337890625,"z":96.51239013671875}},"coords":{"x":1940.2215576171876,"y":-1096.0767822265626,"z":96.57366943359375}},{"offset":{"left":{"x":1989.5108642578126,"y":-995.7977905273438,"z":84.53192901611328},"right":{"x":2005.3375244140626,"y":-1004.3679809570313,"z":84.27709197998047}},"coords":{"x":1997.4241943359376,"y":-1000.0828857421875,"z":84.40451049804688}},{"offset":{"left":{"x":1992.694091796875,"y":-964.9097290039063,"z":79.57564544677735},"right":{"x":2010.294677734375,"y":-961.1401977539063,"z":79.6906509399414}},"coords":{"x":2001.494384765625,"y":-963.0249633789063,"z":79.63314819335938}}]', '{"description":"Circuit race around the oil fields that fuel your cars", "raceType":"circuit_only"}', 'CITIZENID', 'Coffee', 4030, 'CW-4925', '{}', 1),
(44, 'Devils Touge', '[{"coords":{"y":-371.5877990722656,"z":34.87500762939453,"x":-510.4322814941406},"offset":{"right":{"y":-388.5529174804687,"z":34.50762939453125,"x":-511.4569091796875},"left":{"y":-354.6226806640625,"z":35.24238586425781,"x":-509.40765380859377}}},{"coords":{"y":-397.3887939453125,"z":31.70195007324218,"x":-200.75738525390626},"offset":{"right":{"y":-412.4798889160156,"z":32.13766098022461,"x":-192.9427490234375},"left":{"y":-382.2976989746094,"z":31.26623916625977,"x":-208.572021484375}}},{"coords":{"y":-138.5001983642578,"z":56.68759536743164,"x":-87.43092346191406},"offset":{"right":{"y":-142.46287536621095,"z":56.57668304443359,"x":-70.89958953857422},"left":{"y":-134.5375213623047,"z":56.79850769042969,"x":-103.9622573852539}}},{"coords":{"y":78.6716537475586,"z":73.76529693603516,"x":-31.23219490051269},"offset":{"right":{"y":73.51509857177735,"z":73.70114135742188,"x":-17.14653396606445},"left":{"y":83.82820892333985,"z":73.82945251464844,"x":-45.31785583496094}}},{"coords":{"y":386.9282531738281,"z":114.53620147705078,"x":103.458251953125},"offset":{"right":{"y":380.9574279785156,"z":114.23310089111328,"x":108.7740249633789},"left":{"y":392.8990783691406,"z":114.83930206298828,"x":98.1424789428711}}},{"coords":{"y":399.8387451171875,"z":116.81597900390624,"x":318.6685485839844},"offset":{"right":{"y":393.2679443359375,"z":116.7958984375,"x":316.25518798828127},"left":{"y":406.4095458984375,"z":116.8360595703125,"x":321.0819091796875}}},{"coords":{"y":280.1034240722656,"z":102.39488983154296,"x":466.24957275390627},"offset":{"right":{"y":269.73492431640627,"z":102.50691223144533,"x":462.5778503417969},"left":{"y":290.471923828125,"z":102.28286743164063,"x":469.9212951660156}}},{"coords":{"y":309.3448486328125,"z":105.74745178222656,"x":609.338623046875},"offset":{"right":{"y":301.9033508300781,"z":105.58219909667968,"x":614.39794921875},"left":{"y":316.7863464355469,"z":105.91270446777344,"x":604.279296875}}},{"coords":{"y":455.2260437011719,"z":119.83137512207033,"x":909.9212646484376},"offset":{"right":{"y":452.7286071777344,"z":120.31674194335938,"x":921.6484985351563},"left":{"y":457.7234802246094,"z":119.34600830078124,"x":898.1940307617188}}},{"coords":{"y":514.4160766601563,"z":104.01200103759766,"x":981.0866088867188},"offset":{"right":{"y":504.8818359375,"z":103.73435974121094,"x":978.0830688476563},"left":{"y":523.9503173828125,"z":104.28964233398438,"x":984.0901489257813}}},{"coords":{"y":519.5407104492188,"z":94.54176330566406,"x":1056.5831298828126},"offset":{"right":{"y":513.6204833984375,"z":94.4605712890625,"x":1061.963134765625},"left":{"y":525.4609375,"z":94.62295532226563,"x":1051.203125}}},{"coords":{"y":675.14404296875,"z":126.11238098144533,"x":1148.07080078125},"offset":{"right":{"y":671.4967651367188,"z":126.3691635131836,"x":1157.37841796875},"left":{"y":678.7913208007813,"z":125.85559844970705,"x":1138.76318359375}}},{"coords":{"y":755.5865478515625,"z":149.5244903564453,"x":1114.8406982421876},"offset":{"right":{"y":765.583251953125,"z":149.6618194580078,"x":1115.0576171875},"left":{"y":745.58984375,"z":149.3871612548828,"x":1114.623779296875}}},{"coords":{"y":768.6824951171875,"z":153.84754943847657,"x":1078.20068359375},"offset":{"right":{"y":768.1757202148438,"z":153.52317810058595,"x":1088.1826171875},"left":{"y":769.1892700195313,"z":154.1719207763672,"x":1068.21875}}},{"coords":{"y":1146.1414794921876,"z":171.30776977539063,"x":1151.953125},"offset":{"right":{"y":1144.0006103515626,"z":171.34503173828126,"x":1159.6612548828126},"left":{"y":1148.2823486328126,"z":171.2705078125,"x":1144.2449951171876}}},{"coords":{"y":1641.3765869140626,"z":164.5110626220703,"x":1051.6641845703126},"offset":{"right":{"y":1639.1337890625,"z":164.38507080078126,"x":1059.34228515625},"left":{"y":1643.619384765625,"z":164.63705444335938,"x":1043.986083984375}}},{"coords":{"y":1769.32666015625,"z":234.1060028076172,"x":423.2825927734375},"offset":{"right":{"y":1776.271240234375,"z":234.0186462402344,"x":417.5584716796875},"left":{"y":1762.382080078125,"z":234.193359375,"x":429.0067138671875}}},{"coords":{"y":1674.20703125,"z":230.83560180664066,"x":203.83706665039066},"offset":{"right":{"y":1683.5419921875,"z":230.7488250732422,"x":200.2522125244141},"left":{"y":1664.8720703125,"z":230.92237854003904,"x":207.4219207763672}}},{"coords":{"y":1665.563720703125,"z":227.9800720214844,"x":128.28050231933595},"offset":{"right":{"y":1672.8275146484376,"z":228.0259704589844,"x":135.15325927734376},"left":{"y":1658.2999267578126,"z":227.9341735839844,"x":121.4077377319336}}},{"coords":{"y":1860.669677734375,"z":197.6771697998047,"x":-128.5625457763672},"offset":{"right":{"y":1871.186279296875,"z":197.68212890625,"x":-125.33734130859377},"left":{"y":1850.153076171875,"z":197.67221069335936,"x":-131.78775024414063}}},{"coords":{"y":1846.239013671875,"z":197.26138305664066,"x":-228.1758728027344},"offset":{"right":{"y":1852.849853515625,"z":197.2654266357422,"x":-232.6809844970703},"left":{"y":1839.628173828125,"z":197.25733947753904,"x":-223.67076110839845}}},{"coords":{"y":1978.2227783203126,"z":205.1627655029297,"x":-526.2551879882813},"offset":{"right":{"y":1983.9013671875,"z":205.1675262451172,"x":-533.237548828125},"left":{"y":1972.544189453125,"z":205.1580047607422,"x":-519.2728271484375}}},{"coords":{"y":1716.922607421875,"z":200.6162567138672,"x":-753.3041381835938},"offset":{"right":{"y":1717.7093505859376,"z":200.6096954345703,"x":-762.2696533203125},"left":{"y":1716.1358642578126,"z":200.6228179931641,"x":-744.338623046875}}},{"coords":{"y":1554.6968994140626,"z":218.03689575195313,"x":-768.2259521484375},"offset":{"right":{"y":1558.7513427734376,"z":217.84518432617188,"x":-777.3651733398438},"left":{"y":1550.6424560546876,"z":218.2286071777344,"x":-759.0867309570313}}},{"coords":{"y":1133.0103759765626,"z":261.10797119140627,"x":-717.5108032226563},"offset":{"right":{"y":1126.926513671875,"z":260.7527160644531,"x":-725.4392700195313},"left":{"y":1139.09423828125,"z":261.4632263183594,"x":-709.5823364257813}}},{"coords":{"y":923.4232177734376,"z":232.71731567382813,"x":-704.7056884765625},"offset":{"right":{"y":922.2752685546876,"z":232.8983612060547,"x":-714.637939453125},"left":{"y":924.5711669921876,"z":232.53627014160157,"x":-694.7734375}}},{"coords":{"y":786.7579345703125,"z":166.2924041748047,"x":-1052.3134765625},"offset":{"right":{"y":793.7166748046875,"z":166.43870544433595,"x":-1053.05810546875},"left":{"y":779.7991943359375,"z":166.14610290527345,"x":-1051.56884765625}}},{"coords":{"y":476.10845947265627,"z":107.97335815429688,"x":-1412.881591796875},"offset":{"right":{"y":471.08990478515627,"z":108.0354995727539,"x":-1416.1695556640626},"left":{"y":481.12701416015627,"z":107.91121673583985,"x":-1409.5936279296876}}},{"coords":{"y":406.6505432128906,"z":68.27764892578125,"x":-1074.10302734375},"offset":{"right":{"y":407.2733459472656,"z":68.27607727050781,"x":-1082.0787353515626},"left":{"y":406.0277404785156,"z":68.27922058105469,"x":-1066.1273193359376}}},{"coords":{"y":267.3129577636719,"z":63.79012298583984,"x":-1107.6795654296876},"offset":{"right":{"y":284.22369384765627,"z":63.90777587890625,"x":-1109.41552734375},"left":{"y":250.40223693847657,"z":63.67247009277344,"x":-1105.943603515625}}},{"coords":{"y":82.6058578491211,"z":51.82279586791992,"x":-1435.579833984375},"offset":{"right":{"y":81.59521484375,"z":52.07783508300781,"x":-1451.5458984375},"left":{"y":83.61650085449219,"z":51.56775665283203,"x":-1419.61376953125}}},{"coords":{"y":-56.9217643737793,"z":51.01789093017578,"x":-1359.63037109375},"offset":{"right":{"y":-72.90697479248047,"z":50.86559295654297,"x":-1358.95947265625},"left":{"y":-40.93655776977539,"z":51.17018890380859,"x":-1360.30126953125}}},{"coords":{"y":-142.99905395507813,"z":38.72564315795898,"x":-1138.7503662109376},"offset":{"right":{"y":-156.80291748046876,"z":39.10597229003906,"x":-1146.831787109375},"left":{"y":-129.1951904296875,"z":38.3453140258789,"x":-1130.6689453125}}},{"coords":{"y":-152.71517944335938,"z":37.17106246948242,"x":-958.6815185546876},"offset":{"right":{"y":-165.06260681152345,"z":37.53186416625976,"x":-952.0928344726563},"left":{"y":-140.3677520751953,"z":36.81026077270508,"x":-965.2702026367188}}},{"coords":{"y":-79.55953979492188,"z":37.20301818847656,"x":-814.7227783203125},"offset":{"right":{"y":-92.11891174316406,"z":37.2029914855957,"x":-808.537109375},"left":{"y":-67.00016784667969,"z":37.20304489135742,"x":-820.908447265625}}},{"coords":{"y":-144.57159423828126,"z":36.83731842041016,"x":-747.9846801757813},"offset":{"right":{"y":-153.0546417236328,"z":36.85140228271485,"x":-766.0964965820313},"left":{"y":-136.0885467529297,"z":36.82323455810547,"x":-729.8728637695313}}},{"coords":{"y":-324.3406066894531,"z":34.1538200378418,"x":-643.2421264648438},"offset":{"right":{"y":-334.7373352050781,"z":34.16994094848633,"x":-660.3274536132813},"left":{"y":-313.9438781738281,"z":34.13769912719726,"x":-626.1567993164063}}},{"coords":{"y":-369.6502990722656,"z":34.49242782592773,"x":-549.92041015625},"offset":{"right":{"y":-389.6353454589844,"z":34.1157112121582,"x":-549.2449340820313},"left":{"y":-349.6652526855469,"z":34.86914443969726,"x":-550.5958862304688}}}]', '{"raceType":"circuit_only"}', 'CITIZENID', 'Tailshake', 9148, 'CW-7664', '{}', 1),
(45, 'Zancudo Petrol Station', '[{"coords":{"y":2286.38818359375,"z":29.5360164642334,"x":-2582.39453125},"offset":{"right":{"y":2295.38623046875,"z":29.5368709564209,"x":-2582.578369140625},"left":{"y":2277.39013671875,"z":29.5351619720459,"x":-2582.210693359375}}},{"coords":{"y":2266.02197265625,"z":19.92663764953613,"x":-2731.85595703125},"offset":{"right":{"y":2273.914306640625,"z":19.82643890380859,"x":-2739.517578125},"left":{"y":2258.129638671875,"z":20.02683639526367,"x":-2724.1943359375}}},{"coords":{"y":2143.631591796875,"z":39.21545791625976,"x":-2918.5322265625},"offset":{"right":{"y":2152.415771484375,"z":39.20609664916992,"x":-2925.1533203125},"left":{"y":2134.847412109375,"z":39.22481918334961,"x":-2911.9111328125}}},{"coords":{"y":1974.99658203125,"z":30.07115745544433,"x":-2995.92333984375},"offset":{"right":{"y":1978.7825927734376,"z":30.06380653381347,"x":-3006.251220703125},"left":{"y":1971.2105712890626,"z":30.07850837707519,"x":-2985.595458984375}}},{"coords":{"y":1726.0665283203126,"z":36.27307891845703,"x":-3038.636474609375},"offset":{"right":{"y":1724.296630859375,"z":36.2833137512207,"x":-3049.4931640625},"left":{"y":1727.83642578125,"z":36.26284408569336,"x":-3027.77978515625}}},{"coords":{"y":1427.916748046875,"z":24.20453071594238,"x":-3031.9716796875},"offset":{"right":{"y":1435.2930908203126,"z":24.23441886901855,"x":-3040.1318359375},"left":{"y":1420.5404052734376,"z":24.17464256286621,"x":-3023.8115234375}}},{"coords":{"y":1276.93994140625,"z":19.72138023376465,"x":-3097.6484375},"offset":{"right":{"y":1278.2586669921876,"z":19.71355247497558,"x":-3108.569091796875},"left":{"y":1275.6212158203126,"z":19.72920799255371,"x":-3086.727783203125}}},{"coords":{"y":1191.3839111328126,"z":19.85276222229004,"x":-3096.392578125},"offset":{"right":{"y":1186.0137939453126,"z":19.8722858428955,"x":-3100.8828125},"left":{"y":1196.7540283203126,"z":19.83323860168457,"x":-3091.90234375}}},{"coords":{"y":1189.047119140625,"z":21.13960456848144,"x":-3069.420166015625},"offset":{"right":{"y":1183.3162841796876,"z":21.13852882385254,"x":-3067.643310546875},"left":{"y":1194.7779541015626,"z":21.14068031311035,"x":-3071.197021484375}}},{"coords":{"y":1270.015869140625,"z":29.23141288757324,"x":-3019.80908203125},"offset":{"right":{"y":1268.0504150390626,"z":29.27007102966308,"x":-3014.140380859375},"left":{"y":1271.9813232421876,"z":29.1927547454834,"x":-3025.477783203125}}},{"coords":{"y":1322.180419921875,"z":47.55038833618164,"x":-2911.379638671875},"offset":{"right":{"y":1319.749755859375,"z":47.49108123779297,"x":-2916.864990234375},"left":{"y":1324.611083984375,"z":47.60969543457031,"x":-2905.894287109375}}},{"coords":{"y":1309.326416015625,"z":72.23029327392578,"x":-2801.451171875},"offset":{"right":{"y":1305.394775390625,"z":72.24642944335938,"x":-2796.9189453125},"left":{"y":1313.258056640625,"z":72.21415710449219,"x":-2805.9833984375}}},{"coords":{"y":1488.5211181640626,"z":103.85919952392578,"x":-2711.396240234375},"offset":{"right":{"y":1485.25439453125,"z":103.82662200927736,"x":-2706.363525390625},"left":{"y":1491.787841796875,"z":103.89177703857422,"x":-2716.428955078125}}},{"coords":{"y":1505.8619384765626,"z":115.51280212402344,"x":-2662.52392578125},"offset":{"right":{"y":1500.14501953125,"z":116.39110565185549,"x":-2660.92822265625},"left":{"y":1511.578857421875,"z":114.6344985961914,"x":-2664.11962890625}}},{"coords":{"y":1534.9373779296876,"z":118.86908721923828,"x":-2641.859619140625},"offset":{"right":{"y":1532.9229736328126,"z":119.4931869506836,"x":-2636.242431640625},"left":{"y":1536.9517822265626,"z":118.24498748779296,"x":-2647.476806640625}}},{"coords":{"y":1601.122802734375,"z":124.88906860351564,"x":-2639.4921875},"offset":{"right":{"y":1599.2137451171876,"z":124.86848449707033,"x":-2633.803955078125},"left":{"y":1603.0318603515626,"z":124.90965270996094,"x":-2645.180419921875}}},{"coords":{"y":1662.490966796875,"z":140.61363220214845,"x":-2589.830078125},"offset":{"right":{"y":1656.8800048828126,"z":140.6110076904297,"x":-2587.704833984375},"left":{"y":1668.1019287109376,"z":140.6162567138672,"x":-2591.955322265625}}},{"coords":{"y":1699.36572265625,"z":153.52525329589845,"x":-2503.76904296875},"offset":{"right":{"y":1698.755615234375,"z":153.54624938964845,"x":-2497.80029296875},"left":{"y":1699.975830078125,"z":153.50425720214845,"x":-2509.73779296875}}},{"coords":{"y":1809.9937744140626,"z":160.7616729736328,"x":-2483.81591796875},"offset":{"right":{"y":1813.8782958984376,"z":160.82872009277345,"x":-2479.24365234375},"left":{"y":1806.1092529296876,"z":160.6946258544922,"x":-2488.38818359375}}},{"coords":{"y":1926.21240234375,"z":170.69207763671876,"x":-2531.585693359375},"offset":{"right":{"y":1922.115478515625,"z":170.67152404785157,"x":-2527.2021484375},"left":{"y":1930.309326171875,"z":170.71263122558598,"x":-2535.96923828125}}},{"coords":{"y":1942.7227783203128,"z":179.57598876953126,"x":-2398.279296875},"offset":{"right":{"y":1937.2034912109376,"z":179.51528930664066,"x":-2400.631591796875},"left":{"y":1948.2420654296876,"z":179.63668823242188,"x":-2395.927001953125}}},{"coords":{"y":1865.3734130859376,"z":181.78074645996098,"x":-2299.155517578125},"offset":{"right":{"y":1859.37744140625,"z":181.77674865722657,"x":-2299.37548828125},"left":{"y":1871.369384765625,"z":181.7847442626953,"x":-2298.935546875}}},{"coords":{"y":1932.533935546875,"z":188.65647888183598,"x":-2189.466796875},"offset":{"right":{"y":1927.390625,"z":188.6602478027344,"x":-2186.376953125},"left":{"y":1937.67724609375,"z":188.6527099609375,"x":-2192.556640625}}},{"coords":{"y":1997.404052734375,"z":190.11883544921876,"x":-2117.3173828125},"offset":{"right":{"y":1991.4542236328128,"z":190.0986785888672,"x":-2116.543701171875},"left":{"y":2003.3538818359376,"z":190.1389923095703,"x":-2118.091064453125}}},{"coords":{"y":1990.4749755859376,"z":189.40304565429688,"x":-2036.95654296875},"offset":{"right":{"y":1991.129150390625,"z":189.4127655029297,"x":-2042.9207763671876},"left":{"y":1989.82080078125,"z":189.3933258056641,"x":-2030.9923095703128}}},{"coords":{"y":1915.6834716796876,"z":186.04066467285157,"x":-2013.9644775390626},"offset":{"right":{"y":1909.8079833984376,"z":186.0521240234375,"x":-2015.18017578125},"left":{"y":1921.5589599609376,"z":186.02920532226566,"x":-2012.748779296875}}},{"coords":{"y":1847.133056640625,"z":182.6196441650391,"x":-1970.64306640625},"offset":{"right":{"y":1849.92431640625,"z":182.6221466064453,"x":-1975.9542236328128},"left":{"y":1844.341796875,"z":182.6171417236328,"x":-1965.3319091796876}}},{"coords":{"y":1759.655029296875,"z":175.14193725585938,"x":-1950.3385009765626},"offset":{"right":{"y":1753.6700439453126,"z":175.1614227294922,"x":-1949.91455078125},"left":{"y":1765.6400146484376,"z":175.12245178222657,"x":-1950.762451171875}}},{"coords":{"y":1811.4168701171876,"z":165.08514404296876,"x":-1879.3135986328128},"offset":{"right":{"y":1810.0074462890626,"z":165.1204833984375,"x":-1873.4815673828128},"left":{"y":1812.8262939453128,"z":165.0498046875,"x":-1885.1456298828128}}},{"coords":{"y":1881.0499267578128,"z":148.72862243652345,"x":-1794.967041015625},"offset":{"right":{"y":1883.813232421875,"z":148.7108917236328,"x":-1789.6412353515626},"left":{"y":1878.28662109375,"z":148.7463531494141,"x":-1800.2928466796876}}},{"coords":{"y":1996.4200439453128,"z":141.937255859375,"x":-1878.8614501953128},"offset":{"right":{"y":1996.3453369140626,"z":141.9148712158203,"x":-1872.8619384765626},"left":{"y":1996.4947509765626,"z":141.9596405029297,"x":-1884.8609619140626}}},{"coords":{"y":2058.122802734375,"z":122.85993957519533,"x":-1774.36767578125},"offset":{"right":{"y":2053.70849609375,"z":122.89470672607422,"x":-1770.303955078125},"left":{"y":2062.537109375,"z":122.8251724243164,"x":-1778.431396484375}}},{"coords":{"y":2151.24951171875,"z":99.21678924560549,"x":-1656.9517822265626},"offset":{"right":{"y":2146.538818359375,"z":99.30598449707033,"x":-1653.23681640625},"left":{"y":2155.960205078125,"z":99.12759399414064,"x":-1660.666748046875}}},{"coords":{"y":2240.99365234375,"z":82.38408660888672,"x":-1705.3250732421876},"offset":{"right":{"y":2245.822021484375,"z":82.37613677978516,"x":-1701.7633056640626},"left":{"y":2236.165283203125,"z":82.39203643798828,"x":-1708.8868408203126}}},{"coords":{"y":2304.875732421875,"z":65.41776275634766,"x":-1856.7689208984376},"offset":{"right":{"y":2310.856201171875,"z":65.4240951538086,"x":-1856.284912109375},"left":{"y":2298.895263671875,"z":65.41143035888672,"x":-1857.2529296875}}},{"coords":{"y":2278.445068359375,"z":46.92208099365234,"x":-2015.054443359375},"offset":{"right":{"y":2284.436279296875,"z":46.94633102416992,"x":-2014.732421875},"left":{"y":2272.453857421875,"z":46.89783096313476,"x":-2015.37646484375}}},{"coords":{"y":2308.68115234375,"z":37.09455490112305,"x":-2112.849853515625},"offset":{"right":{"y":2314.656494140625,"z":37.09966278076172,"x":-2113.39404296875},"left":{"y":2302.705810546875,"z":37.08944702148437,"x":-2112.3056640625}}},{"coords":{"y":2273.703369140625,"z":32.19904708862305,"x":-2257.154541015625},"offset":{"right":{"y":2278.8701171875,"z":32.19766235351562,"x":-2260.204833984375},"left":{"y":2268.53662109375,"z":32.20043182373047,"x":-2254.104248046875}}},{"coords":{"y":2291.46875,"z":31.5549030303955,"x":-2438.587646484375},"offset":{"right":{"y":2297.1806640625,"z":31.57423019409179,"x":-2436.751220703125},"left":{"y":2285.7568359375,"z":31.53557586669922,"x":-2440.424072265625}}},{"coords":{"y":2286.3828125,"z":29.52339363098144,"x":-2582.52685546875},"offset":{"right":{"y":2295.3798828125,"z":29.51794242858886,"x":-2582.757568359375},"left":{"y":2277.3857421875,"z":29.52884483337402,"x":-2582.296142578125}}}]', NULL, 'CITIZENID', 'ilmicioletale', 4933, 'CW-8087', '{}', 1),
(46, 'Zancudo Sprint', '[{"coords":{"z":44.11223220825195,"x":-2256.849365234375,"y":4326.6884765625},"offset":{"left":{"z":44.19839859008789,"x":-2264.6513671875,"y":4324.92236328125},"right":{"z":44.02606582641601,"x":-2249.04736328125,"y":4328.45458984375}}},{"coords":{"z":40.85072708129883,"x":-2264.4267578125,"y":4377.568359375},"offset":{"left":{"z":40.73799133300781,"x":-2268.205078125,"y":4378.87646484375},"right":{"z":40.96346282958984,"x":-2260.6484375,"y":4376.26025390625}}},{"coords":{"z":38.74330139160156,"x":-2242.9189453125,"y":4431.54248046875},"offset":{"left":{"z":38.80965805053711,"x":-2245.475830078125,"y":4434.61767578125},"right":{"z":38.67694473266601,"x":-2240.362060546875,"y":4428.46728515625}}},{"coords":{"z":34.05620193481445,"x":-2199.084228515625,"y":4485.59130859375},"offset":{"left":{"z":33.84563827514648,"x":-2202.66455078125,"y":4487.3623046875},"right":{"z":34.26676559448242,"x":-2195.50390625,"y":4483.8203125}}},{"coords":{"z":33.96925354003906,"x":-2164.881591796875,"y":4518.5078125},"offset":{"left":{"z":33.96320343017578,"x":-2165.021240234375,"y":4522.50537109375},"right":{"z":33.97530364990234,"x":-2164.741943359375,"y":4514.51025390625}}},{"coords":{"z":28.82595252990722,"x":-2090.8564453125,"y":4511.24658203125},"offset":{"left":{"z":28.81850051879882,"x":-2091.1552734375,"y":4515.2353515625},"right":{"z":28.83340454101562,"x":-2090.5576171875,"y":4507.2578125}}},{"coords":{"z":27.6301155090332,"x":-2035.1630859375,"y":4523.50830078125},"offset":{"left":{"z":27.73784255981445,"x":-2033.6153564453128,"y":4527.1953125},"right":{"z":27.52238845825195,"x":-2036.7108154296876,"y":4519.8212890625}}},{"coords":{"z":32.30507278442383,"x":-1972.865966796875,"y":4489.171875},"offset":{"left":{"z":32.32128524780273,"x":-1969.9371337890626,"y":4491.89599609375},"right":{"z":32.28886032104492,"x":-1975.7947998046876,"y":4486.44775390625}}},{"coords":{"z":33.38861846923828,"x":-1958.9832763671876,"y":4471.875},"offset":{"left":{"z":33.13693237304687,"x":-1955.70263671875,"y":4474.1494140625},"right":{"z":33.64030456542969,"x":-1962.263916015625,"y":4469.6005859375}}},{"coords":{"z":34.17923355102539,"x":-1946.1064453125,"y":4460.71728515625},"offset":{"left":{"z":33.38080215454101,"x":-1945.668701171875,"y":4466.64794921875},"right":{"z":34.97766494750976,"x":-1946.544189453125,"y":4454.78662109375}}},{"coords":{"z":29.56040573120117,"x":-1920.5986328125,"y":4477.65869140625},"offset":{"left":{"z":29.17958450317382,"x":-1923.9195556640626,"y":4481.376953125},"right":{"z":29.94122695922851,"x":-1917.2777099609376,"y":4473.9404296875}}},{"coords":{"z":26.16768646240234,"x":-1883.20458984375,"y":4480.52587890625},"offset":{"left":{"z":25.90925025939941,"x":-1884.395263671875,"y":4485.375},"right":{"z":26.42612266540527,"x":-1882.013916015625,"y":4475.6767578125}}},{"coords":{"z":21.62620162963867,"x":-1844.819091796875,"y":4499.92626953125},"offset":{"left":{"z":21.19057464599609,"x":-1843.781494140625,"y":4504.7978515625},"right":{"z":22.06182861328125,"x":-1845.856689453125,"y":4495.0546875}}},{"coords":{"z":16.81292915344238,"x":-1811.54150390625,"y":4479.18408203125},"offset":{"left":{"z":16.54586410522461,"x":-1810.4273681640626,"y":4484.05126953125},"right":{"z":17.07999420166015,"x":-1812.6556396484376,"y":4474.31689453125}}},{"coords":{"z":5.41567516326904,"x":-1757.879638671875,"y":4463.9736328125},"offset":{"left":{"z":5.73346138000488,"x":-1755.2833251953126,"y":4468.23486328125},"right":{"z":5.0978889465332,"x":-1760.4759521484376,"y":4459.71240234375}}},{"coords":{"z":1.87412655353546,"x":-1665.1468505859376,"y":4449.53759765625},"offset":{"left":{"z":1.41591942310333,"x":-1662.7906494140626,"y":4453.923828125},"right":{"z":2.3323335647583,"x":-1667.5030517578126,"y":4445.1513671875}}},{"coords":{"z":1.8424162864685,"x":-1614.2169189453126,"y":4380.48046875},"offset":{"left":{"z":1.88582789897918,"x":-1609.75732421875,"y":4382.7412109375},"right":{"z":1.79900467395782,"x":-1618.676513671875,"y":4378.2197265625}}},{"coords":{"z":3.76294469833374,"x":-1553.65234375,"y":4327.0869140625},"offset":{"left":{"z":3.58115029335021,"x":-1551.467529296875,"y":4331.58056640625},"right":{"z":3.94473910331726,"x":-1555.837158203125,"y":4322.59326171875}}},{"coords":{"z":2.42341828346252,"x":-1466.15966796875,"y":4304.28515625},"offset":{"left":{"z":2.45702457427978,"x":-1465.7359619140626,"y":4310.27001953125},"right":{"z":2.38981199264526,"x":-1466.5833740234376,"y":4298.30029296875}}},{"coords":{"z":4.15459728240966,"x":-1402.850830078125,"y":4303.64990234375},"offset":{"left":{"z":3.52234697341918,"x":-1402.2645263671876,"y":4307.5556640625},"right":{"z":4.78684759140014,"x":-1403.4371337890626,"y":4299.744140625}}},{"coords":{"z":5.65349292755126,"x":-1342.9195556640626,"y":4318.92431640625},"offset":{"left":{"z":5.80060863494873,"x":-1345.2916259765626,"y":4322.1416015625},"right":{"z":5.5063772201538,"x":-1340.5474853515626,"y":4315.70703125}}},{"coords":{"z":7.41466426849365,"x":-1237.251953125,"y":4362.29150390625},"offset":{"left":{"z":7.43791055679321,"x":-1237.9112548828126,"y":4366.23681640625},"right":{"z":7.39141798019409,"x":-1236.5926513671876,"y":4358.34619140625}}},{"coords":{"z":7.41084861755371,"x":-1165.62060546875,"y":4365.07763671875},"offset":{"left":{"z":7.41402626037597,"x":-1166.43701171875,"y":4368.99365234375},"right":{"z":7.40767097473144,"x":-1164.80419921875,"y":4361.16162109375}}},{"coords":{"z":13.34563732147216,"x":-1071.8681640625,"y":4371.7412109375},"offset":{"left":{"z":15.04289054870605,"x":-1070.1124267578126,"y":4382.466796875},"right":{"z":11.64838409423828,"x":-1073.6239013671876,"y":4361.015625}}},{"coords":{"z":11.22719764709472,"x":-962.3970336914064,"y":4350.21484375},"offset":{"left":{"z":11.03585147857666,"x":-962.6928100585938,"y":4355.20263671875},"right":{"z":11.41854381561279,"x":-962.1012573242188,"y":4345.22705078125}}},{"coords":{"z":19.5855770111084,"x":-876.5358276367188,"y":4391.9765625},"offset":{"left":{"z":19.68398475646972,"x":-879.4190673828125,"y":4396.060546875},"right":{"z":19.48716926574707,"x":-873.652587890625,"y":4387.892578125}}},{"coords":{"z":18.91035842895507,"x":-809.7577514648438,"y":4410.39013671875},"offset":{"left":{"z":19.11100387573242,"x":-808.6151123046875,"y":4415.25390625},"right":{"z":18.70971298217773,"x":-810.900390625,"y":4405.5263671875}}},{"coords":{"z":19.67461204528808,"x":-745.44873046875,"y":4412.794921875},"offset":{"left":{"z":19.71253585815429,"x":-746.3036499023438,"y":4417.72119140625},"right":{"z":19.63668823242187,"x":-744.5938110351563,"y":4407.86865234375}}},{"coords":{"z":25.32780265808105,"x":-687.7816772460938,"y":4388.78857421875},"offset":{"left":{"z":25.22755622863769,"x":-685.8093872070313,"y":4393.3818359375},"right":{"z":25.42804908752441,"x":-689.7539672851563,"y":4384.1953125}}},{"coords":{"z":50.91108322143555,"x":-589.7083740234375,"y":4363.71240234375},"offset":{"left":{"z":51.00346755981445,"x":-588.5853271484375,"y":4367.55029296875},"right":{"z":50.81869888305664,"x":-590.8314208984375,"y":4359.87451171875}}},{"coords":{"z":65.78436279296875,"x":-495.2115783691406,"y":4353.5146484375},"offset":{"left":{"z":65.775634765625,"x":-492.7489013671875,"y":4356.66650390625},"right":{"z":65.7930908203125,"x":-497.67425537109377,"y":4350.36279296875}}},{"coords":{"z":56.82502365112305,"x":-416.52154541015627,"y":4289.4990234375},"offset":{"left":{"z":56.74670791625976,"x":-414.2548522949219,"y":4292.7939453125},"right":{"z":56.90333938598633,"x":-418.7882385253906,"y":4286.2041015625}}},{"coords":{"z":42.81773376464844,"x":-338.3056335449219,"y":4252.20166015625},"offset":{"left":{"z":42.83132934570312,"x":-335.0643005371094,"y":4254.54541015625},"right":{"z":42.80413818359375,"x":-341.5469665527344,"y":4249.85791015625}}},{"coords":{"z":44.20049667358398,"x":-241.4145965576172,"y":4228.1298828125},"offset":{"left":{"z":44.20173645019531,"x":-241.0870361328125,"y":4232.1162109375},"right":{"z":44.19925689697265,"x":-241.74215698242188,"y":4224.1435546875}}},{"coords":{"z":44.13401412963867,"x":-202.7253875732422,"y":4220.5595703125},"offset":{"left":{"z":44.09271240234375,"x":-203.25828552246098,"y":4226.53564453125},"right":{"z":44.17531585693359,"x":-202.19248962402345,"y":4214.58349609375}}},{"coords":{"z":44.35789108276367,"x":-167.77093505859376,"y":4245.66748046875},"offset":{"left":{"z":44.35652542114258,"x":-171.08551025390626,"y":4249.4111328125},"right":{"z":44.35925674438476,"x":-164.45635986328126,"y":4241.923828125}}},{"coords":{"z":45.26468658447265,"x":-100.05821990966796,"y":4293.8525390625},"offset":{"left":{"z":45.26012802124023,"x":-102.30169677734377,"y":4297.1640625},"right":{"z":45.26924514770508,"x":-97.8147430419922,"y":4290.541015625}}},{"coords":{"z":56.46329498291015,"x":-49.6675796508789,"y":4408.77734375},"offset":{"left":{"z":56.71890640258789,"x":-52.76509094238281,"y":4411.29541015625},"right":{"z":56.20768356323242,"x":-46.570068359375,"y":4406.25927734375}}},{"coords":{"z":59.12195587158203,"x":13.43776893615722,"y":4452.548828125},"offset":{"left":{"z":59.19240570068359,"x":12.60110664367675,"y":4456.45947265625},"right":{"z":59.05150604248047,"x":14.27443122863769,"y":4448.63818359375}}},{"coords":{"z":72.6594467163086,"x":127.75250244140624,"y":4425.84130859375},"offset":{"left":{"z":72.69580078125,"x":129.2264862060547,"y":4429.5595703125},"right":{"z":72.62309265136719,"x":126.27851104736328,"y":4422.123046875}}},{"coords":{"z":61.98148727416992,"x":299.3467712402344,"y":4516.10693359375},"offset":{"left":{"z":61.78820419311523,"x":299.27532958984377,"y":4522.103515625},"right":{"z":62.17477035522461,"x":299.418212890625,"y":4510.1103515625}}},{"coords":{"z":62.27444076538086,"x":368.2682495117188,"y":4460.0400390625},"offset":{"left":{"z":62.13192749023437,"x":373.38275146484377,"y":4463.173828125},"right":{"z":62.41695404052734,"x":363.15374755859377,"y":4456.90625}}},{"coords":{"z":62.74337387084961,"x":444.2218017578125,"y":4361.22021484375},"offset":{"left":{"z":62.9765739440918,"x":445.04388427734377,"y":4367.1591796875},"right":{"z":62.51017379760742,"x":443.3997192382813,"y":4355.28125}}},{"coords":{"z":55.14636993408203,"x":495.34326171875,"y":4311.740234375},"offset":{"left":{"z":55.05460357666015,"x":501.2787170410156,"y":4312.61328125},"right":{"z":55.2381362915039,"x":489.4078063964844,"y":4310.8671875}}},{"coords":{"z":50.04796600341797,"x":863.4036254882813,"y":4255.78125},"offset":{"left":{"z":49.67533874511719,"x":857.4392700195313,"y":4256.31787109375},"right":{"z":50.42059326171875,"x":869.3679809570313,"y":4255.24462890625}}},{"coords":{"z":57.36433029174805,"x":1071.971923828125,"y":4445.73779296875},"offset":{"left":{"z":57.37883758544922,"x":1074.3017578125,"y":4451.26708984375},"right":{"z":57.34982299804687,"x":1069.64208984375,"y":4440.20849609375}}},{"coords":{"z":54.7417984008789,"x":1214.8389892578126,"y":4456.384765625},"offset":{"left":{"z":54.80121612548828,"x":1211.279052734375,"y":4461.21435546875},"right":{"z":54.68238067626953,"x":1218.39892578125,"y":4451.55517578125}}},{"coords":{"z":58.28782272338867,"x":1346.6715087890626,"y":4489.55712890625},"offset":{"left":{"z":58.22243499755859,"x":1343.8048095703126,"y":4494.82763671875},"right":{"z":58.35321044921875,"x":1349.5382080078126,"y":4484.28662109375}}},{"coords":{"z":50.41799163818359,"x":1543.9686279296876,"y":4561.90185546875},"offset":{"left":{"z":50.50675201416015,"x":1542.01416015625,"y":4567.57373046875},"right":{"z":50.32923126220703,"x":1545.923095703125,"y":4556.22998046875}}}]', '{"raceType":"sprint_only"}', 'CITIZENID', 'ilmicioletale', 4896, 'CW-4267', '{}', 1),
(47, 'HSPU', '[{"coords":{"z":325.15087890625,"x":-387.7688598632813,"y":1179.626220703125},"offset":{"left":{"z":323.9072570800781,"x":-386.2536315917969,"y":1184.2259521484376},"right":{"z":326.3945007324219,"x":-389.2840881347656,"y":1175.0264892578126}}},{"coords":{"z":310.418701171875,"x":-259.7069396972656,"y":1264.41943359375},"offset":{"left":{"z":310.43096923828127,"x":-266.79766845703127,"y":1268.1236572265626},"right":{"z":310.40643310546877,"x":-252.61619567871095,"y":1260.7152099609376}}},{"coords":{"z":294.2252197265625,"x":-179.09573364257813,"y":1378.920654296875},"offset":{"left":{"z":294.2637634277344,"x":-186.6234130859375,"y":1376.2127685546876},"right":{"z":294.1866760253906,"x":-171.56805419921876,"y":1381.6285400390626}}},{"coords":{"z":300.8497619628906,"x":-517.8108520507813,"y":1326.0838623046876},"offset":{"left":{"z":300.7950439453125,"x":-516.2027587890625,"y":1318.247314453125},"right":{"z":300.90447998046877,"x":-519.4189453125,"y":1333.92041015625}}},{"coords":{"z":265.19891357421877,"x":-698.6935424804688,"y":1188.0963134765626},"offset":{"left":{"z":263.8399963378906,"x":-694.852294921875,"y":1183.6920166015626},"right":{"z":266.5578308105469,"x":-702.5347900390625,"y":1192.5006103515626}}},{"coords":{"z":261.7866821289063,"x":-768.1461181640625,"y":1191.78466796875},"offset":{"left":{"z":260.826171875,"x":-773.5426635742188,"y":1189.344482421875},"right":{"z":262.7471923828125,"x":-762.7495727539063,"y":1194.224853515625}}},{"coords":{"z":200.73719787597657,"x":-763.452392578125,"y":1683.3760986328126},"offset":{"left":{"z":199.7495269775391,"x":-768.3964233398438,"y":1686.62890625},"right":{"z":201.7248687744141,"x":-758.5083618164063,"y":1680.123291015625}}},{"coords":{"z":205.365951538086,"x":-534.3758544921875,"y":1965.3997802734376},"offset":{"left":{"z":204.1248779296875,"x":-539.9415893554688,"y":1967.2659912109376},"right":{"z":206.6070251464844,"x":-528.8101196289063,"y":1963.5335693359376}}},{"coords":{"z":197.89540100097657,"x":-253.92404174804688,"y":1832.31884765625},"offset":{"left":{"z":196.87339782714845,"x":-256.4438171386719,"y":1837.6673583984376},"right":{"z":198.9174041748047,"x":-251.40428161621098,"y":1826.9703369140626}}},{"coords":{"z":197.92236328125,"x":-124.20548248291016,"y":1859.6407470703128},"offset":{"left":{"z":196.553451538086,"x":-122.8287353515625,"y":1865.3179931640626},"right":{"z":199.2912750244141,"x":-125.5822296142578,"y":1853.9635009765626}}},{"coords":{"z":226.381591796875,"x":83.5237808227539,"y":1695.611083984375},"offset":{"left":{"z":226.3815155029297,"x":86.13288116455078,"y":1701.01416015625},"right":{"z":226.3816680908203,"x":80.91468048095703,"y":1690.2080078125}}},{"coords":{"z":238.85606384277345,"x":155.65158081054688,"y":1485.46728515625},"offset":{"left":{"z":237.69227600097657,"x":160.73800659179688,"y":1488.4293212890626},"right":{"z":240.0198516845703,"x":150.56515502929688,"y":1482.5052490234376}}},{"coords":{"z":238.3094024658203,"x":239.0494842529297,"y":1350.8895263671876},"offset":{"left":{"z":236.8118896484375,"x":244.7320251464844,"y":1352.100341796875},"right":{"z":239.80691528320313,"x":233.366943359375,"y":1349.6787109375}}},{"coords":{"z":254.4127197265625,"x":134.11788940429688,"y":1392.736572265625},"offset":{"left":{"z":252.95652770996098,"x":133.60386657714845,"y":1386.938720703125},"right":{"z":255.8689117431641,"x":134.6319122314453,"y":1398.534423828125}}},{"coords":{"z":282.0643615722656,"x":-79.83805084228516,"y":1504.904541015625},"offset":{"left":{"z":282.0642395019531,"x":-81.96759796142578,"y":1499.295166015625},"right":{"z":282.0644836425781,"x":-77.70850372314453,"y":1510.513916015625}}},{"coords":{"z":287.66021728515627,"x":-140.47406005859376,"y":1512.3170166015626},"offset":{"left":{"z":287.7491760253906,"x":-139.9065704345703,"y":1504.337646484375},"right":{"z":287.5712585449219,"x":-141.0415496826172,"y":1520.29638671875}}},{"coords":{"z":306.1158142089844,"x":-460.981689453125,"y":1331.3038330078126},"offset":{"left":{"z":306.1566162109375,"x":-453.0932312011719,"y":1332.634521484375},"right":{"z":306.07501220703127,"x":-468.8701477050781,"y":1329.97314453125}}},{"coords":{"z":325.16595458984377,"x":-430.4809875488281,"y":1190.9625244140626},"offset":{"left":{"z":324.1077270507813,"x":-429.1232604980469,"y":1196.7103271484376},"right":{"z":326.2241821289063,"x":-431.8387145996094,"y":1185.2147216796876}}}]', '{"description":"If you dont beat the 2:10 lap time you have to buy me a coffee", "raceType":"circuit_only"}', 'CITIZENID', 'NoSwear', 3959, 'CW-9030', '{}', 1),
(48, 'Southside Sprint', '[{"coords":{"y":-1760.225830078125,"z":29.36194038391113,"x":-113.32921600341796},"offset":{"right":{"y":-1766.4486083984376,"z":29.21957778930664,"x":-118.35480499267578},"left":{"y":-1754.0030517578126,"z":29.50430297851562,"x":-108.30362701416016}}},{"coords":{"y":-1894.669921875,"z":21.21682167053222,"x":68.70814514160156},"offset":{"right":{"y":-1899.2752685546876,"z":21.13143730163574,"x":73.97917175292969},"left":{"y":-1890.0645751953126,"z":21.30220603942871,"x":63.43711853027344}}},{"coords":{"y":-1868.48388671875,"z":23.82795143127441,"x":114.32415771484377},"offset":{"right":{"y":-1874.7091064453126,"z":23.48455047607422,"x":111.1416015625},"left":{"y":-1862.2586669921876,"z":24.17135238647461,"x":117.5067138671875}}},{"coords":{"y":-1914.4783935546876,"z":22.8807258605957,"x":203.72703552246098},"offset":{"right":{"y":-1920.3785400390626,"z":22.22195434570312,"x":200.01840209960936},"left":{"y":-1908.5782470703126,"z":23.53949737548828,"x":207.4356689453125}}},{"coords":{"y":-1968.9581298828126,"z":18.42771530151367,"x":166.9515838623047},"offset":{"right":{"y":-1964.344482421875,"z":18.4072093963623,"x":161.68716430664063},"left":{"y":-1973.57177734375,"z":18.44822120666504,"x":172.21600341796876}}},{"coords":{"y":-2028.5673828125,"z":17.87018585205078,"x":137.2245330810547},"offset":{"right":{"y":-2028.233642578125,"z":17.67826652526855,"x":130.23512268066407},"left":{"y":-2028.901123046875,"z":18.062105178833,"x":144.2139434814453}}},{"coords":{"y":-2049.568603515625,"z":17.91439437866211,"x":198.43118286132813},"offset":{"right":{"y":-2061.236083984375,"z":18.02547836303711,"x":192.6990203857422},"left":{"y":-2037.901123046875,"z":17.80331039428711,"x":204.1633453369141}}},{"coords":{"y":-2152.796875,"z":14.19787788391113,"x":311.0249938964844},"offset":{"right":{"y":-2160.6240234375,"z":13.54529857635498,"x":304.8353576660156},"left":{"y":-2144.9697265625,"z":14.85045719146728,"x":317.2146301269531}}},{"coords":{"y":-2144.107421875,"z":17.64271736145019,"x":412.7559509277344},"offset":{"right":{"y":-2149.88916015625,"z":17.69853019714355,"x":420.9148254394531},"left":{"y":-2138.32568359375,"z":17.58690452575683,"x":404.5970764160156}}},{"coords":{"y":-2077.64453125,"z":23.15605545043945,"x":468.5089111328125},"offset":{"right":{"y":-2084.546875,"z":23.29125213623047,"x":475.7435607910156},"left":{"y":-2070.7421875,"z":23.02085876464844,"x":461.2742614746094}}},{"coords":{"y":-2019.6002197265626,"z":23.17243385314941,"x":449.6446228027344},"offset":{"right":{"y":-2009.7174072265626,"z":23.24762535095215,"x":459.56048583984377},"left":{"y":-2029.4830322265626,"z":23.09724235534668,"x":439.728759765625}}},{"coords":{"y":-1891.3895263671876,"z":25.48711204528809,"x":330.5835266113281},"offset":{"right":{"y":-1885.3892822265626,"z":25.14642333984375,"x":335.86376953125},"left":{"y":-1897.3897705078126,"z":25.82780075073242,"x":325.30328369140627}}},{"coords":{"y":-1763.9510498046876,"z":28.72109031677246,"x":177.21697998046876},"offset":{"right":{"y":-1757.955810546875,"z":28.62443351745605,"x":182.51304626464845},"left":{"y":-1769.9462890625,"z":28.81774711608886,"x":171.92091369628907}}},{"coords":{"y":-1611.87548828125,"z":28.85005187988281,"x":-4.60164546966552},"offset":{"right":{"y":-1606.2987060546876,"z":28.76941299438477,"x":1.13354778289794},"left":{"y":-1617.4522705078126,"z":28.93069076538086,"x":-10.336838722229}}},{"coords":{"y":-1530.240234375,"z":33.3100357055664,"x":-101.75933837890624},"offset":{"right":{"y":-1524.38134765625,"z":33.12421035766601,"x":-96.31517791748049},"left":{"y":-1536.09912109375,"z":33.4958610534668,"x":-107.20349884033205}}},{"coords":{"y":-1439.5008544921876,"z":30.93794631958008,"x":-214.89122009277345},"offset":{"right":{"y":-1433.1258544921876,"z":30.94374656677246,"x":-210.05804443359376},"left":{"y":-1445.8758544921876,"z":30.93214607238769,"x":-219.72439575195313}}},{"coords":{"y":-1422.414306640625,"z":30.86265563964844,"x":-256.2709045410156},"offset":{"right":{"y":-1415.4532470703126,"z":30.74725723266601,"x":-256.9991149902344},"left":{"y":-1429.3753662109376,"z":30.97805404663086,"x":-255.54269409179688}}},{"coords":{"y":-1460.218994140625,"z":30.85860633850097,"x":-282.7162780761719},"offset":{"right":{"y":-1459.104248046875,"z":30.89967536926269,"x":-289.6268310546875},"left":{"y":-1461.333740234375,"z":30.81753730773925,"x":-275.80572509765627}}},{"coords":{"y":-1638.488525390625,"z":18.65974426269531,"x":-357.8591613769531},"offset":{"right":{"y":-1634.31494140625,"z":18.60874557495117,"x":-363.4786987304687},"left":{"y":-1642.662109375,"z":18.71074295043945,"x":-352.2396240234375}}},{"coords":{"y":-1816.564208984375,"z":20.89498138427734,"x":-402.2857360839844},"offset":{"right":{"y":-1818.5216064453126,"z":20.74164962768554,"x":-409.0047607421875},"left":{"y":-1814.6068115234376,"z":21.04831314086914,"x":-395.5667114257813}}},{"coords":{"y":-1834.2818603515626,"z":23.41063499450683,"x":-330.70989990234377},"offset":{"right":{"y":-1841.1490478515626,"z":23.22631454467773,"x":-332.0543518066406},"left":{"y":-1827.4146728515626,"z":23.59495544433593,"x":-329.3654479980469}}},{"coords":{"y":-1821.98974609375,"z":29.49941825866699,"x":-231.40773010253904},"offset":{"right":{"y":-1828.048828125,"z":29.59061241149902,"x":-227.90362548828126},"left":{"y":-1815.9306640625,"z":29.40822410583496,"x":-234.91183471679688}}},{"coords":{"y":-1782.8223876953126,"z":29.40845489501953,"x":-165.7869415283203},"offset":{"right":{"y":-1788.4813232421876,"z":29.3069839477539,"x":-161.6680145263672},"left":{"y":-1777.1634521484376,"z":29.50992584228515,"x":-169.90586853027345}}}]', '{"description":"South Side is on the hunt for the ultimate Race King or Queen. Are you the chosen one to claim the crownNULL", "raceType":"sprint_only"}', 'CITIZENID', 'ciphertv', 2582, 'CW-3610', '{}', 1),
(49, 'High-Hill Hijinks', '[{"coords":{"z":24.18918800354004,"y":-174.23878479003907,"x":-2058.68896484375},"offset":{"left":{"z":24.21828079223632,"y":-181.7250518798828,"x":-2055.868408203125},"right":{"z":24.16009521484375,"y":-166.7525177001953,"x":-2061.509521484375}}},{"coords":{"z":16.39933967590332,"y":-233.72691345214845,"x":-2134.77197265625},"offset":{"left":{"z":16.48214530944824,"y":-237.74609375,"x":-2127.85546875},"right":{"z":16.3165340423584,"y":-229.70773315429688,"x":-2141.6884765625}}},{"coords":{"z":12.6775951385498,"y":-332.6751403808594,"x":-2184.907958984375},"offset":{"left":{"z":12.87374210357666,"y":-341.1178283691406,"x":-2181.79638671875},"right":{"z":12.48144817352295,"y":-324.2324523925781,"x":-2188.01953125}}},{"coords":{"z":16.91022109985351,"y":-212.4425811767578,"x":-2464.942138671875},"offset":{"left":{"z":16.9064826965332,"y":-218.8575439453125,"x":-2467.74365234375},"right":{"z":16.91395950317382,"y":-206.02761840820313,"x":-2462.140625}}},{"coords":{"z":14.1447696685791,"y":57.62279891967773,"x":-2826.685791015625},"offset":{"left":{"z":14.14350032806396,"y":51.25756454467773,"x":-2829.598388671875},"right":{"z":14.14603900909423,"y":63.98803329467773,"x":-2823.773193359375}}},{"coords":{"z":14.85400962829589,"y":232.63751220703126,"x":-3068.1494140625},"offset":{"left":{"z":15.0361623764038,"y":226.58119201660157,"x":-3071.65478515625},"right":{"z":14.67185688018798,"y":238.69383239746098,"x":-3064.64404296875}}},{"coords":{"z":20.42885398864746,"y":745.8052978515625,"x":-3084.89013671875},"offset":{"left":{"z":20.17327499389648,"y":749.8613891601563,"x":-3090.589599609375},"right":{"z":20.68443298339844,"y":741.7492065429688,"x":-3079.190673828125}}},{"coords":{"z":16.05182647705078,"y":836.9495849609375,"x":-3123.770263671875},"offset":{"left":{"z":15.9230031967163,"y":834.4703369140625,"x":-3130.315185546875},"right":{"z":16.18065071105957,"y":839.4288330078125,"x":-3117.225341796875}}},{"coords":{"z":12.07406234741211,"y":982.0936279296875,"x":-3229.374755859375},"offset":{"left":{"z":12.17106819152832,"y":981.1641845703125,"x":-3238.326171875},"right":{"z":11.97705650329589,"y":983.0230712890625,"x":-3220.42333984375}}},{"coords":{"z":8.89853382110595,"y":1199.06494140625,"x":-3180.9599609375},"offset":{"left":{"z":8.96695232391357,"y":1199.2152099609376,"x":-3189.95849609375},"right":{"z":8.83011531829834,"y":1198.9146728515626,"x":-3171.96142578125}}},{"coords":{"z":19.77123260498047,"y":1253.911865234375,"x":-3109.22021484375},"offset":{"left":{"z":19.75432777404785,"y":1252.8624267578126,"x":-3101.289306640625},"right":{"z":19.78813743591309,"y":1254.9613037109376,"x":-3117.151123046875}}},{"coords":{"z":21.32436370849609,"y":1189.839111328125,"x":-3066.968994140625},"offset":{"left":{"z":21.2685604095459,"y":1195.16259765625,"x":-3069.736328125},"right":{"z":21.38016700744629,"y":1184.515625,"x":-3064.20166015625}}},{"coords":{"z":32.69803619384765,"y":1298.2100830078126,"x":-3004.870849609375},"offset":{"left":{"z":32.67031478881836,"y":1301.46435546875,"x":-3009.91162109375},"right":{"z":32.72575759887695,"y":1294.955810546875,"x":-2999.830078125}}},{"coords":{"z":77.6662368774414,"y":1335.9649658203126,"x":-2777.5234375},"offset":{"left":{"z":77.65728759765625,"y":1339.7662353515626,"x":-2782.165771484375},"right":{"z":77.67518615722656,"y":1332.1636962890626,"x":-2772.881103515625}}},{"coords":{"z":124.50038146972656,"y":1473.685302734375,"x":-2633.997314453125},"offset":{"left":{"z":124.55901336669922,"y":1475.7025146484376,"x":-2628.346923828125},"right":{"z":124.4417495727539,"y":1471.6680908203126,"x":-2639.647705078125}}},{"coords":{"z":162.81524658203126,"y":1118.884765625,"x":-2623.475830078125},"offset":{"left":{"z":162.8806610107422,"y":1120.389892578125,"x":-2617.66796875},"right":{"z":162.7498321533203,"y":1117.379638671875,"x":-2629.28369140625}}},{"coords":{"z":194.8414764404297,"y":1034.8189697265626,"x":-2422.194091796875},"offset":{"left":{"z":194.8628387451172,"y":1040.7296142578126,"x":-2421.16259765625},"right":{"z":194.8201141357422,"y":1028.9083251953126,"x":-2423.2255859375}}},{"coords":{"z":186.9688720703125,"y":995.6871948242188,"x":-2157.74951171875},"offset":{"left":{"z":187.08534240722657,"y":999.5621337890624,"x":-2153.170166015625},"right":{"z":186.85240173339845,"y":991.812255859375,"x":-2162.328857421875}}},{"coords":{"z":162.05120849609376,"y":822.8612670898438,"x":-2019.4385986328126},"offset":{"left":{"z":162.06826782226563,"y":822.1405029296875,"x":-2013.4820556640626},"right":{"z":162.03414916992188,"y":823.58203125,"x":-2025.3951416015626}}},{"coords":{"z":140.5968780517578,"y":751.1669311523438,"x":-1903.937255859375},"offset":{"left":{"z":140.6139373779297,"y":755.91259765625,"x":-1907.6085205078126},"right":{"z":140.57981872558595,"y":746.4212646484375,"x":-1900.2659912109376}}},{"coords":{"z":139.4486541748047,"y":797.2158203125,"x":-1765.43505859375},"offset":{"left":{"z":139.5384979248047,"y":792.7322387695313,"x":-1760.0601806640626},"right":{"z":139.3588104248047,"y":801.6994018554688,"x":-1770.8099365234376}}},{"coords":{"z":125.13976287841796,"y":671.649658203125,"x":-1922.4866943359376},"offset":{"left":{"z":125.07227325439452,"y":667.267578125,"x":-1917.0284423828126},"right":{"z":125.2072525024414,"y":676.03173828125,"x":-1927.9449462890626}}},{"coords":{"z":93.8378677368164,"y":383.4694213867187,"x":-1968.0806884765626},"offset":{"left":{"z":93.89115142822266,"y":384.2811584472656,"x":-1961.128173828125},"right":{"z":93.78458404541016,"y":382.6576843261719,"x":-1975.033203125}}},{"coords":{"z":66.98880767822266,"y":41.03237152099609,"x":-1746.31396484375},"offset":{"left":{"z":67.11170959472656,"y":55.1412239074707,"x":-1733.5889892578126},"right":{"z":66.86590576171875,"y":26.92351913452148,"x":-1759.0389404296876}}},{"coords":{"z":54.96126174926758,"y":-194.32379150390626,"x":-1587.6162109375},"offset":{"left":{"z":55.02985763549805,"y":-196.7978973388672,"x":-1581.068359375},"right":{"z":54.89266586303711,"y":-191.8496856689453,"x":-1594.1640625}}},{"coords":{"z":45.21129989624023,"y":-339.1641540527344,"x":-1760.25146484375},"offset":{"left":{"z":45.23727798461914,"y":-345.2388000488281,"x":-1763.7296142578126},"right":{"z":45.18532180786133,"y":-333.0895080566406,"x":-1756.7733154296876}}},{"coords":{"z":36.81180191040039,"y":-197.1964569091797,"x":-1888.3553466796876},"offset":{"left":{"z":36.52742767333984,"y":-202.4972991943359,"x":-1892.918212890625},"right":{"z":37.09617614746094,"y":-191.89561462402345,"x":-1883.79248046875}}}]', NULL, 'CITIZENID', 'xdDevion', 6049, 'CW-9628', '{}', 1);

-- Structure for `racer_names`
DROP TABLE IF EXISTS `racer_names`;
CREATE TABLE `racer_names` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` text NOT NULL,
  `racername` text NOT NULL,
  `lasttouched` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `races` int(11) NOT NULL DEFAULT 0,
  `wins` int(11) NOT NULL DEFAULT 0,
  `tracks` int(11) NOT NULL DEFAULT 0,
  `auth` varchar(50) DEFAULT 'racer',
  `crew` varchar(50) DEFAULT NULL,
  `createdby` varchar(50) DEFAULT NULL,
  `revoked` tinyint(4) DEFAULT 0,
  `ranking` int(11) DEFAULT 0,
  `active` int(11) NOT NULL DEFAULT 0,
  `crypto` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4;

-- Data for `racer_names`
INSERT INTO `racer_names` (`id`, `citizenid`, `racername`, `lasttouched`, `races`, `wins`, `tracks`, `auth`, `crew`, `createdby`, `revoked`, `ranking`, `active`, `crypto`) VALUES
(48, 'ETK100KY', 'PierreMoraes', 1782531372000.0, 0, 0, 0, 'god', 'Fordas', 'ETK100KY', 0, 0, 1, 0);

-- Structure for `racing_crews`
DROP TABLE IF EXISTS `racing_crews`;
CREATE TABLE `racing_crews` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `crew_name` text DEFAULT NULL,
  `members` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `wins` int(11) DEFAULT NULL,
  `races` int(11) DEFAULT NULL,
  `rank` int(11) DEFAULT NULL,
  `founder_name` text DEFAULT NULL,
  `founder_citizenid` text DEFAULT NULL,
  `tag` varchar(6) DEFAULT NULL,
  `banner_url` text DEFAULT NULL,
  `logo_url` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#6366f1',
  PRIMARY KEY (`id`) USING BTREE,
  CONSTRAINT `members` CHECK (json_valid(`members`))
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4;

-- Data for `racing_crews`
INSERT INTO `racing_crews` (`id`, `crew_name`, `members`, `wins`, `races`, `rank`, `founder_name`, `founder_citizenid`, `tag`, `banner_url`, `logo_url`, `color`) VALUES
(17, 'Fordas', '[{"citizenID": null, "racername": "PierreMoraes", "rank": 0}]', 0, 0, 0, 'PierreMoraes', NULL, 'CCC', 'https://usagif.com/wp-content/uploads/gifs/race-car-6.gif', 'https://i.pinimg.com/originals/c5/c6/79/c5c67952a3a87c237d5889644c6963e9.gif', '#6366f1');

-- Structure for `racing_races`
DROP TABLE IF EXISTS `racing_races`;
CREATE TABLE `racing_races` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `raceId` varchar(50) NOT NULL,
  `trackId` varchar(50) NOT NULL,
  `results` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `amountOfRacers` int(11) NOT NULL,
  `laps` int(11) NOT NULL,
  `hostName` varchar(255) DEFAULT NULL,
  `maxClass` varchar(50) DEFAULT NULL,
  `ghosting` tinyint(1) NOT NULL DEFAULT 0,
  `ranked` tinyint(1) NOT NULL DEFAULT 0,
  `reversed` tinyint(1) NOT NULL DEFAULT 0,
  `firstPerson` tinyint(1) NOT NULL DEFAULT 0,
  `automated` tinyint(1) NOT NULL DEFAULT 0,
  `drift` tinyint(1) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  `silent` tinyint(1) NOT NULL DEFAULT 0,
  `buyIn` int(11) NOT NULL DEFAULT 0,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_raceId` (`raceId`),
  KEY `idx_trackId` (`trackId`),
  KEY `idx_timestamp` (`timestamp`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `rcore_guidebook_categories`
DROP TABLE IF EXISTS `rcore_guidebook_categories`;
CREATE TABLE `rcore_guidebook_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `label` varchar(255) NOT NULL,
  `key` varchar(255) NOT NULL,
  `order_number` int(11) DEFAULT 1,
  `is_enabled` tinyint(1) DEFAULT 1,
  `default_expand` tinyint(1) DEFAULT 1,
  `attributes` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rcore_guidebook_categories_key_uindex` (`key`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- Data for `rcore_guidebook_categories`
INSERT INTO `rcore_guidebook_categories` (`id`, `label`, `key`, `order_number`, `is_enabled`, `default_expand`, `attributes`) VALUES
(1, 'Home', 'home', 1, 1, 1, '{}'),
(2, 'Empregos', 'empregos', 2, 1, 1, '{"permissions":{"enabled":false,"jobs":[]}}');

-- Structure for `rcore_guidebook_pages`
DROP TABLE IF EXISTS `rcore_guidebook_pages`;
CREATE TABLE `rcore_guidebook_pages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `label` varchar(255) NOT NULL,
  `key` varchar(255) NOT NULL,
  `category_key` varchar(255) NOT NULL,
  `order_number` int(11) DEFAULT 1,
  `is_enabled` tinyint(1) DEFAULT 1,
  `content` longtext DEFAULT NULL,
  `attributes` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rcore_guidebook_pages_key_uindex` (`key`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Data for `rcore_guidebook_pages`
INSERT INTO `rcore_guidebook_pages` (`id`, `label`, `key`, `category_key`, `order_number`, `is_enabled`, `content`, `attributes`) VALUES
(1, 'Welcome', 'welcome', 'home', 1, 1, '<h2>Welcome to this server :)</h2>\n        <p>This is the demo page of rcore_guidebook resource.</p>\n        <p>You can change all this with the administration command if you have the rights to do.<br /><br /></p>\n        <p>If you need any help contact us on our discord <a href="https://discord.gg/F28PfsY">https://discord.gg/F28PfsY</a></p>', '{}');

-- Structure for `rcore_guidebook_points`
DROP TABLE IF EXISTS `rcore_guidebook_points`;
CREATE TABLE `rcore_guidebook_points` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `key` varchar(50) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `can_navigate` tinyint(1) NOT NULL DEFAULT 1,
  `blip_sprite` varchar(255) DEFAULT NULL,
  `blip_color` int(11) DEFAULT NULL,
  `blip_display_type` int(11) DEFAULT 4,
  `blip_size` float DEFAULT 1,
  `blip_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `marker_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `marker_size` varchar(255) DEFAULT NULL,
  `marker_draw_distance` int(11) DEFAULT NULL,
  `marker_type` varchar(255) DEFAULT NULL,
  `marker_color` varchar(255) DEFAULT NULL,
  `show_date` timestamp NULL DEFAULT NULL,
  `hide_date` timestamp NULL DEFAULT NULL,
  `content` mediumtext DEFAULT NULL,
  `help_key` varchar(255) DEFAULT NULL,
  `draw_distance` int(11) DEFAULT NULL,
  `position` varchar(255) NOT NULL DEFAULT 'vector3(0,0,0)',
  `size` float DEFAULT 1,
  `color` varchar(255) DEFAULT NULL,
  `is_rotation_enabled` tinyint(1) DEFAULT 1,
  `marker_rotation` varchar(255) DEFAULT '{"x":0.0,"y":0.0,"z":0.0}',
  `font` tinyint(1) DEFAULT 0,
  `attributes` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rcore_guidebook_points_key_uindex` (`key`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- Structure for `real_vehicleshop`
DROP TABLE IF EXISTS `real_vehicleshop`;
CREATE TABLE `real_vehicleshop` (
  `id` int(11) DEFAULT NULL,
  `information` longtext DEFAULT NULL,
  `vehicles` longtext DEFAULT NULL,
  `categories` longtext DEFAULT NULL,
  `feedbacks` longtext DEFAULT NULL,
  `complaints` longtext DEFAULT NULL,
  `preorders` longtext DEFAULT NULL,
  `employees` longtext DEFAULT NULL,
  `soldvehicles` longtext DEFAULT NULL,
  `transactions` longtext DEFAULT NULL,
  `perms` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Data for `real_vehicleshop`
INSERT INTO `real_vehicleshop` (`id`, `information`, `vehicles`, `categories`, `feedbacks`, `complaints`, `preorders`, `employees`, `soldvehicles`, `transactions`, `perms`) VALUES
(1, '{"Discount":0,"Money":10000,"Name":"Real Cardealer","Owner":"","Rating":0}', '[{"price":150000,"stock":1,"label":"T20","category":"sports","name":"t20","model":"Custom","discount":0,"img":"https://docs.fivem.net/vehicles/t20.webp","information":{"Braking":100,"TopSpeed":273,"Suspension":100,"Handling":89,"Acceleration":89}},{"price":50000,"stock":1,"label":"Sultan RS","category":"sedans","name":"sultanrs","model":"","discount":0,"img":"https://docs.fivem.net/vehicles/sultanrs.webp","information":{"Braking":100,"TopSpeed":273,"Suspension":100,"Handling":89,"Acceleration":89}}]', '[{"name":"all","label":"All"},{"name":"sports","label":"Sports"},{"name":"sedans","label":"Sedans"},{"name":"muscle","label":"Muscles"},{"name":"super","label":"Supers"}]', '[]', '[]', '[]', '[]', '[]', '[]', '[{"editable":false,"label":"Owner","permissions":[{"label":"Administration","description":"The player can, for example, change the company name and other management actions like perm create.","name":"administration","value":true},{"label":"Withdraw & Deposit","description":"Player can withdraw and deposit money.","name":"withdrawdeposit","value":true},{"label":"Preorder","description":"Player can accept/reject preorder request.","name":"preorder","value":true},{"label":"Discount","description":"Player can start discount campaign.","name":"discount","value":true},{"label":"Remove Log","description":"Player can remove all log data.","name":"removelog","value":true},{"label":"Bonus","description":"Player can give bonus to other staff members.","name":"bonus","value":true},{"label":"Raise","description":"Player can bring a raise.","name":"raise","value":true},{"label":"Fire Employees","description":"Player can fire staff members.","name":"fire","value":true},{"label":"Edit Staff Rank","description":"Player can demote and promote employees.","name":"rankchange","value":true},{"label":"Hire Staff","description":"Player can hire staff members.","name":"hire","value":true},{"label":"Give Penalty","description":"Player can give penalty to other staff members.","name":"penalty","value":true},{"label":"Edit/Remove/Add Category","description":"Player can add, remove and edit categories.","name":"category","value":true},{"label":"Buy Vehicle Stock","description":"Player can buy vehicle stock.","name":"buyvehicle","value":true},{"label":"Edit Vehicles","description":"Player can edit vehicle category, price, give discount etc.","name":"editvehicle","value":true},{"label":"Remove Feedbacks","description":"Player can remove feedbacks.","name":"removefeedback","value":true},{"label":"Remove Complaints","description":"Player can remove complaints.","name":"removecomplaints","value":true}],"name":"owner","removable":false}]'),
(2, '{"Discount":0,"Money":10000,"Name":"Real Boatshop","Owner":"","Rating":0}', '[{"price":15000,"stock":1,"label":"Seashark2","category":"all","name":"seashark2","model":"Normal","discount":0,"img":"https://docs.fivem.net/vehicles/seashark2.webp","information":{"Braking":100,"TopSpeed":273,"Suspension":100,"Handling":89,"Acceleration":89}},{"price":50000,"stock":1,"label":"Seashark3","category":"all","name":"seashark3","model":"Turbo","discount":0,"img":"https://docs.fivem.net/vehicles/seashark3.webp","information":{"Braking":100,"TopSpeed":273,"Suspension":100,"Handling":89,"Acceleration":89}}]', '[{"name":"all","label":"All"}]', '[]', '[]', '[]', '[]', '[]', '[]', '[{"editable":false,"label":"Owner","permissions":[{"label":"Administration","description":"The player can, for example, change the company name and other management actions like perm create.","name":"administration","value":true},{"label":"Withdraw & Deposit","description":"Player can withdraw and deposit money.","name":"withdrawdeposit","value":true},{"label":"Preorder","description":"Player can accept/reject preorder request.","name":"preorder","value":true},{"label":"Discount","description":"Player can start discount campaign.","name":"discount","value":true},{"label":"Remove Log","description":"Player can remove all log data.","name":"removelog","value":true},{"label":"Bonus","description":"Player can give bonus to other staff members.","name":"bonus","value":true},{"label":"Raise","description":"Player can bring a raise.","name":"raise","value":true},{"label":"Fire Employees","description":"Player can fire staff members.","name":"fire","value":true},{"label":"Edit Staff Rank","description":"Player can demote and promote employees.","name":"rankchange","value":true},{"label":"Hire Staff","description":"Player can hire staff members.","name":"hire","value":true},{"label":"Give Penalty","description":"Player can give penalty to other staff members.","name":"penalty","value":true},{"label":"Edit/Remove/Add Category","description":"Player can add, remove and edit categories.","name":"category","value":true},{"label":"Buy Vehicle Stock","description":"Player can buy vehicle stock.","name":"buyvehicle","value":true},{"label":"Edit Vehicles","description":"Player can edit vehicle category, price, give discount etc.","name":"editvehicle","value":true},{"label":"Remove Feedbacks","description":"Player can remove feedbacks.","name":"removefeedback","value":true},{"label":"Remove Complaints","description":"Player can remove complaints.","name":"removecomplaints","value":true}],"name":"owner","removable":false}]'),
(3, '{"Discount":0,"Money":10000,"Name":"Real Aircraft","Owner":"","Rating":0}', '[{"price":50000,"stock":1,"label":"Volatus","category":"helicopter","name":"volatus","model":"Luxury Helicopter","discount":0,"img":"https://docs.fivem.net/vehicles/volatus.webp","information":{"Braking":100,"TopSpeed":273,"Suspension":100,"Handling":89,"Acceleration":89}},{"price":750000,"stock":1,"label":"Buzzard","category":"helicopter","name":"buzzard","model":"Combat Helicopter","discount":0,"img":"https://docs.fivem.net/vehicles/buzzard.webp","information":{"Braking":95,"TopSpeed":250,"Suspension":95,"Handling":90,"Acceleration":90}}]', '[{"name":"all","label":"All"},{"name":"helicopter","label":"Helicopter"},{"name":"plane","label":"Plane"}]', '[]', '[]', '[]', '[]', '[]', '[]', '[{"editable":false,"label":"Owner","permissions":[{"label":"Administration","description":"The player can, for example, change the company name and other management actions like perm create.","name":"administration","value":true},{"label":"Withdraw & Deposit","description":"Player can withdraw and deposit money.","name":"withdrawdeposit","value":true},{"label":"Preorder","description":"Player can accept/reject preorder request.","name":"preorder","value":true},{"label":"Discount","description":"Player can start discount campaign.","name":"discount","value":true},{"label":"Remove Log","description":"Player can remove all log data.","name":"removelog","value":true},{"label":"Bonus","description":"Player can give bonus to other staff members.","name":"bonus","value":true},{"label":"Raise","description":"Player can bring a raise.","name":"raise","value":true},{"label":"Fire Employees","description":"Player can fire staff members.","name":"fire","value":true},{"label":"Edit Staff Rank","description":"Player can demote and promote employees.","name":"rankchange","value":true},{"label":"Hire Staff","description":"Player can hire staff members.","name":"hire","value":true},{"label":"Give Penalty","description":"Player can give penalty to other staff members.","name":"penalty","value":true},{"label":"Edit/Remove/Add Category","description":"Player can add, remove and edit categories.","name":"category","value":true},{"label":"Buy Vehicle Stock","description":"Player can buy vehicle stock.","name":"buyvehicle","value":true},{"label":"Edit Vehicles","description":"Player can edit vehicle category, price, give discount etc.","name":"editvehicle","value":true},{"label":"Remove Feedbacks","description":"Player can remove feedbacks.","name":"removefeedback","value":true},{"label":"Remove Complaints","description":"Player can remove complaints.","name":"removecomplaints","value":true}],"name":"owner","removable":false}]');

-- Structure for `rf_dealership_favorites`
DROP TABLE IF EXISTS `rf_dealership_favorites`;
CREATE TABLE `rf_dealership_favorites` (
  `identifier` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  PRIMARY KEY (`identifier`,`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `rf_dealership_vehicles`
DROP TABLE IF EXISTS `rf_dealership_vehicles`;
CREATE TABLE `rf_dealership_vehicles` (
  `model` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `brand` varchar(50) NOT NULL,
  `category` varchar(50) NOT NULL,
  `level` int(11) NOT NULL DEFAULT 1,
  `price` int(11) NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 0,
  `class` varchar(50) NOT NULL,
  `image` varchar(255) DEFAULT 'img/default.png',
  `isNew` tinyint(1) NOT NULL DEFAULT 0,
  `isLimited` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `rf_dealership_vehicles`
INSERT INTO `rf_dealership_vehicles` (`model`, `name`, `brand`, `category`, `level`, `price`, `stock`, `class`, `image`, `isNew`, `isLimited`) VALUES
('adder', 'Adder', 'Honda', 'sports', 1, 80000, 5, 'Esportivo', 'img/adder.jpg', 0, 0),
('civic2008', 'Honda Civic Si 2008', 'Honda', 'sports', 1, 80000, 5, 'Esportivo', 'img/civic2008.png', 0, 0),
('gli24ghost', 'Volkswagen Jetta GLI 2024', 'Volkswagen', 'sports', 2, 240000, 3, 'Sedan Esportivo', 'img/jettagli2024.png', 1, 0),
('gnivushighline', 'Volkswagen Nivus Highline 2024', 'Volkswagen', 'suv', 1, 145000, 5, 'SUV Compacto', 'img/nivus2024.png', 1, 0),
('jester4', 'Jester 4', 'Volkswagen', 'suv', 1, 145000, 5, 'SUV Compacto', 'img/nivus2024.png', 1, 0),
('zentorno', 'Zentorno', 'Volkswagen', 'sports', 2, 240000, 3, 'Sedan Esportivo', 'img/jettagli2024.png', 1, 0);

-- Structure for `territories`
DROP TABLE IF EXISTS `territories`;
CREATE TABLE `territories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `label` varchar(100) NOT NULL,
  `polyzone_points` longtext DEFAULT NULL,
  `npcs` longtext DEFAULT NULL,
  `center_coords` varchar(100) DEFAULT NULL,
  `center_radius` float NOT NULL DEFAULT 10,
  `gang` varchar(50) DEFAULT NULL,
  `influence` int(11) NOT NULL DEFAULT 100,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4;

-- Data for `territories`
INSERT INTO `territories` (`id`, `name`, `label`, `polyzone_points`, `npcs`, `center_coords`, `center_radius`, `gang`, `influence`) VALUES
(14, 'test2', 'TESTEEEE 2', '[{"y":-1513.0499267578126,"x":-857.8313598632813},{"y":-1616.2880859375,"x":-965.7904052734375},{"y":-1571.2408447265626,"x":-1002.5093994140625},{"y":-1514.0953369140626,"x":-962.2236938476563},{"y":-1474.95361328125,"x":-876.2911987304688}]', '[{"z":5.06128120422363,"h":113.25652313232422,"model":"s_m_y_dealer_01","y":-1519.1019287109376,"x":-868.4617919921875},{"z":4.68056535720825,"h":188.37387084960938,"model":"s_m_y_dealer_01","y":-1509.5318603515626,"x":-912.8621826171875},{"z":4.98182249069213,"h":99.70966339111328,"model":"s_m_y_dealer_01","y":-1576.9105224609376,"x":-968.2720336914063}]', '{"z":5.86908435821533,"y":-1539.7305908203126,"x":-926.8931274414063}', 3, 'ballas', 100),
(15, 'teste3', 'TESTE 3', '[{"y":-1430.195556640625,"x":-893.054931640625},{"y":-1384.9937744140626,"x":-908.90771484375},{"y":-1419.06689453125,"x":-1011.0036010742188},{"y":-1406.40966796875,"x":-1015.1959228515625},{"y":-1367.4486083984376,"x":-1005.6267700195313},{"y":-1307.0716552734376,"x":-1040.987548828125},{"y":-1397.256591796875,"x":-1078.17431640625},{"y":-1470.8929443359376,"x":-1075.0662841796876},{"y":-1461.5157470703126,"x":-1076.49365234375}]', '[{"z":5.50546932220459,"h":57.86487579345703,"model":"s_m_y_dealer_01","y":-1413.0631103515626,"x":-1027.6024169921876},{"z":8.00040531158447,"h":152.7488250732422,"model":"s_m_y_dealer_01","y":-1437.7635498046876,"x":-975.4213256835938},{"z":7.84703159332275,"h":30.78129386901855,"model":"s_m_y_dealer_01","y":-1416.57080078125,"x":-937.3638305664063}]', '{"z":6.86380338668823,"y":-1422.309814453125,"x":-945.06298828125}', 4, 'ballas', 100),
(16, 'cocoteimoso', 'Coco Teimoso', '[{"y":-1019.7009887695313,"x":-809.3255615234375},{"y":-856.8849487304688,"x":-845.8272094726563},{"y":-844.4534912109375,"x":-787.4292602539063},{"y":-849.171142578125,"x":-759.2716674804688},{"y":-851.2244262695313,"x":-654.6094360351563},{"y":-950.5711669921875,"x":-652.7057495117188},{"y":-972.6178588867188,"x":-653.7600708007813},{"y":-1019.7139282226563,"x":-662.8229370117188},{"y":-1044.3074951171876,"x":-683.3656005859375},{"y":-1058.7265625,"x":-702.81884765625},{"y":-1071.637939453125,"x":-723.5455322265625},{"y":-1087.6123046875,"x":-748.7617797851563},{"y":-1091.45263671875,"x":-767.4847412109375}]', '[{"z":13.45947265625,"x":-759.503662109375,"model":"s_m_y_dealer_01","y":-1030.494384765625,"h":229.47628784179688},{"z":16.19874191284179,"x":-700.5653076171875,"model":"s_m_y_dealer_01","y":-1004.865234375,"h":274.12384033203127},{"z":24.95787048339843,"x":-686.7889404296875,"model":"s_m_y_dealer_01","y":-887.1447143554688,"h":42.86517715454101},{"z":21.81062507629394,"x":-800.9148559570313,"model":"s_m_y_dealer_01","y":-889.1256103515625,"h":355.225341796875}]', '{"z":24.40281105041504,"y":-908.5177001953125,"x":-692.3572387695313}', 10, 'ballas', 100);

-- Structure for `territories_globals`
DROP TABLE IF EXISTS `territories_globals`;
CREATE TABLE `territories_globals` (
  `key_name` varchar(50) NOT NULL,
  `value` longtext DEFAULT NULL,
  PRIMARY KEY (`key_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data for `territories_globals`
INSERT INTO `territories_globals` (`key_name`, `value`) VALUES
('allow_flips_outside_combat', '1'),
('combat_cooldown_days', '1'),
('combat_end_timestamp', '1781971200'),
('combat_event_active', '1'),
('combat_influence_state', '{"test2":{"ballas":53}}'),
('combat_interval_days', '1'),
('combat_start_hour', '18'),
('member_limit_per_level', '5'),
('next_combat_timestamp', '1781908776'),
('npc_customer_base_delay_seconds', '30'),
('npc_customer_despawn_seconds', '15'),
('npc_customer_enabled', '1'),
('npc_customer_max_active', '1'),
('npc_customer_max_delay_seconds', '300'),
('npc_customer_player_radius', '85'),
('npc_customer_spawn_max_distance', '50'),
('npc_customer_spawn_min_distance', '35'),
('npc_customer_walk_timeout_seconds', '60'),
('sales_intensity', '100'),
('xp_rival_kill', '5'),
('xp_tick_interval_seconds', '60'),
('xp_tick_rival_center', '25');

-- Structure for `track_times`
DROP TABLE IF EXISTS `track_times`;
CREATE TABLE `track_times` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trackId` varchar(50) NOT NULL,
  `racerName` varchar(50) NOT NULL,
  `carClass` varchar(50) NOT NULL,
  `vehicleModel` varchar(255) NOT NULL,
  `raceType` varchar(50) NOT NULL,
  `time` int(11) NOT NULL,
  `reversed` tinyint(1) NOT NULL DEFAULT 0,
  `pbHistory` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_trackId` (`trackId`),
  KEY `idx_racerName` (`racerName`),
  KEY `idx_track_racer_class` (`trackId`,`racerName`,`carClass`,`raceType`,`reversed`),
  KEY `idx_time` (`time`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- Data for `track_times`
INSERT INTO `track_times` (`id`, `trackId`, `racerName`, `carClass`, `vehicleModel`, `raceType`, `time`, `reversed`, `pbHistory`, `timestamp`) VALUES
(1, 'CW-7666', 'Pierre', 'A', 'Elegy RH8', 'Circuit', 39255, 0, '[39255]', 1782358829000.0),
(3, 'CW-7666', 'Pierre', 'S', 'Elegy RH8', 'Circuit', 35430, 0, '[36963,35430]', 1782360925000.0);

-- Structure for `users`
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `userId` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license2` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fivem` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discord` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`userId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for `users`
INSERT INTO `users` (`userId`, `username`, `license`, `license2`, `fivem`, `discord`) VALUES
(1, 'ChillyCrab8454', 'license:96d348f246a7b8d3624f6d7190ec5355d126076d', 'license2:96d348f246a7b8d3624f6d7190ec5355d126076d', 'fivem:16720039', 'discord:340522406332465152');

-- Structure for `vehicle_engates`
DROP TABLE IF EXISTS `vehicle_engates`;
CREATE TABLE `vehicle_engates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `placa` varchar(20) NOT NULL,
  `tipo` varchar(10) NOT NULL COMMENT 'femea ou macho',
  `item` varchar(64) NOT NULL COMMENT 'nome do item do engate',
  `model` varchar(64) NOT NULL COMMENT 'modelo 3D do engate',
  `offset_x` float NOT NULL DEFAULT 0,
  `offset_y` float NOT NULL DEFAULT 0,
  `offset_z` float NOT NULL DEFAULT 0,
  `rot_x` float NOT NULL DEFAULT 0,
  `rot_y` float NOT NULL DEFAULT 0,
  `rot_z` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_placa_tipo` (`placa`,`tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;

-- Structure for `vehicle_financing`
DROP TABLE IF EXISTS `vehicle_financing`;
CREATE TABLE `vehicle_financing` (
  `vehicleId` int(11) NOT NULL,
  `balance` int(11) DEFAULT NULL,
  `paymentamount` int(11) DEFAULT NULL,
  `paymentsleft` int(11) DEFAULT NULL,
  `financetime` int(11) DEFAULT NULL,
  PRIMARY KEY (`vehicleId`),
  CONSTRAINT `vehicleId` FOREIGN KEY (`vehicleId`) REFERENCES `player_vehicles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `vehicle_parts`
DROP TABLE IF EXISTS `vehicle_parts`;
CREATE TABLE `vehicle_parts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `plate` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Placa do veiculo',
  `part` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Identificador da peca',
  `stage` tinyint(4) NOT NULL DEFAULT 1 COMMENT 'Nivel/estagio da peca',
  `installed_km` int(10) unsigned NOT NULL DEFAULT 0,
  `durability` int(10) unsigned NOT NULL DEFAULT 0,
  `citizen_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'CitizenID de quem instalou',
  `installed_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'Data e hora da instalacao',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plate_part` (`plate`,`part`),
  KEY `idx_plate` (`plate`),
  KEY `idx_citizen_id` (`citizen_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Structure for `warns`
DROP TABLE IF EXISTS `warns`;
CREATE TABLE `warns` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `license` varchar(50) NOT NULL,
  `reason` text NOT NULL,
  `warnedby` varchar(50) NOT NULL,
  `warnedtime` bigint(20) NOT NULL DEFAULT unix_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Structure for `weed_plants`
DROP TABLE IF EXISTS `weed_plants`;
CREATE TABLE `weed_plants` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `property` varchar(30) DEFAULT NULL,
  `stage` tinyint(4) NOT NULL DEFAULT 1,
  `sort` varchar(30) NOT NULL,
  `gender` enum('male','female') NOT NULL,
  `food` tinyint(4) NOT NULL DEFAULT 100,
  `health` tinyint(4) NOT NULL DEFAULT 100,
  `stageProgress` tinyint(4) NOT NULL DEFAULT 0,
  `coords` tinytext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `wizating_dragstrip_highscores`
DROP TABLE IF EXISTS `wizating_dragstrip_highscores`;
CREATE TABLE `wizating_dragstrip_highscores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) NOT NULL,
  `vehicle_name` varchar(50) NOT NULL,
  `finish_time` float NOT NULL,
  `finish_speed` float NOT NULL,
  `track_length` float NOT NULL,
  `race_date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Structure for `wizating_dragstrip_objects`
DROP TABLE IF EXISTS `wizating_dragstrip_objects`;
CREATE TABLE `wizating_dragstrip_objects` (
  `id` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `wizating_stage_box_data` longtext COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`wizating_stage_box_data`)),
  `wizating_time_billboard_left_data` longtext COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`wizating_time_billboard_left_data`)),
  `wizating_time_billboard_right_data` longtext COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`wizating_time_billboard_right_data`)),
  `wizating_dragrace_scoretv_data` longtext COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`wizating_dragrace_scoretv_data`)),
  `wizating_treelight_body_data` longtext COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`wizating_treelight_body_data`)),
  `extra_track_objects` longtext COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`extra_track_objects`)),
  `finishLineDistance` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- Data for `wizating_dragstrip_objects`
INSERT INTO `wizating_dragstrip_objects` (`id`, `wizating_stage_box_data`, `wizating_time_billboard_left_data`, `wizating_time_billboard_right_data`, `wizating_dragrace_scoretv_data`, `wizating_treelight_body_data`, `extra_track_objects`, `finishLineDistance`) VALUES
(1, '{"coords":{"z":39.4150390625,"y":3234.438720703125,"x":1641.8323974609376},"heading":104.06405639648438}', '{}', '{}', '{}', '{}', '[]', 201.17);

-- Structure for `wizating_dyno`
DROP TABLE IF EXISTS `wizating_dyno`;
CREATE TABLE `wizating_dyno` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `vehData` longtext NOT NULL,
  `plate` varchar(50) NOT NULL,
  `owned` int(11) NOT NULL DEFAULT 0,
  `model` varchar(50) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `plate` (`plate`,`model`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Structure for `xt_prison`
DROP TABLE IF EXISTS `xt_prison`;
CREATE TABLE `xt_prison` (
  `identifier` varchar(100) NOT NULL,
  `jailtime` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`identifier`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- Data for `xt_prison`
INSERT INTO `xt_prison` (`identifier`, `jailtime`) VALUES
('ETK100KY', 0);

-- Structure for `xt_prison_items`
DROP TABLE IF EXISTS `xt_prison_items`;
CREATE TABLE `xt_prison_items` (
  `owner` varchar(60) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  UNIQUE KEY `owner` (`owner`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

SET FOREIGN_KEY_CHECKS=1;

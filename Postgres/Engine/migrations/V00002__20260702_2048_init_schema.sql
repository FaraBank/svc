CREATE TABLE authorization_role_permissions (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  role varchar(255) NOT NULL,
  permission varchar(255) NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (role, permission)
);


CREATE TABLE bank_accounts (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  balance_last_update timestamp,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  currency_id int8 NOT NULL,
  name varchar(255),
  balance_signed decimal(19, 5) NOT NULL,
  balance_absolute decimal(19, 5) NOT NULL,
  number varchar(255) NOT NULL,
  iban varchar(255) NOT NULL,
  customer_id varchar(255) NOT NULL,
  comment varchar(255) NOT NULL,
  bank_enterprise_id int8,
  owner_global_id uuid NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id)
);


CREATE TABLE bank_enterprises (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  name varchar(255) NOT NULL,
  bic varchar(255) NOT NULL,
  logo_id int8,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id)
);


CREATE TABLE clients (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  name varchar(255) NOT NULL,
  latest_version_id int8,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (name)
);


CREATE TABLE client_platforms (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  client_id int8 NOT NULL,
  platform_id int8 NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (client_id, platform_id)
);


CREATE TABLE client_versions (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  released timestamp NOT NULL,
  deprecation timestamp,
  expiration timestamp,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  client_id int8 NOT NULL,
  version_code varchar(255) NOT NULL,
  version_number int4 NOT NULL,
  version_key varchar(255) NOT NULL,
  download_link varchar(255) NOT NULL,
  changes varchar(255) NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (client_id, version_code),
  UNIQUE (client_id, version_number),
  UNIQUE (version_key)
);


CREATE TABLE currencies (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  key varchar(255) NOT NULL,
  symbol varchar(255) NOT NULL,
  order_index int4 NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id)
);


CREATE TABLE endpoints_version_clients (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  endpoints_version int4 NOT NULL,
  client_version_id int8 NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (endpoints_version, client_version_id)
);


CREATE TABLE files (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  last_downloaded timestamp,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  version_global_id uuid NOT NULL,
  version_permanent_url varchar(255),
  pattern_id int8 NOT NULL,
  entity_global_id uuid NOT NULL,
  file_name varchar(255) NOT NULL,
  title varchar(255) NOT NULL,
  description varchar(255) NOT NULL,
  owner_global_id uuid,
  uploader_id uuid NOT NULL,
  downloads_count int8 NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (pattern_id, entity_global_id)
);


CREATE TABLE file_patterns (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  key varchar(255) NOT NULL UNIQUE,
  entity_type varchar(255) NOT NULL,
  property_name varchar(255) NOT NULL,
  extensions varchar(255) NOT NULL,
  max_length int8 NOT NULL,
  authorization_expression varchar(255) NOT NULL,
  download_mode varchar(255) NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id)
);


CREATE TABLE file_versions (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  file_id int8 NOT NULL,
  extension varchar(255) NOT NULL,
  mime_type varchar(255) NOT NULL,
  bytes_count int8 NOT NULL,
  sha512 varchar(255) NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id)
);


CREATE TABLE file_version_properties (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  file_version_id int8 NOT NULL,
  key varchar(255) NOT NULL,
  VALUE varchar(255) NOT NULL,
  POSITION int4 NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (file_version_id, key)
);


CREATE TABLE localized_resources (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  entity_class varchar(255) NOT NULL,
  entity_global_id uuid NOT NULL,
  key varchar(255) NOT NULL,
  culture varchar(50) NOT NULL,
  VALUE varchar(255) NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id)
);


CREATE TABLE platforms (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  name varchar(255) NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id),
  UNIQUE (name)
);


CREATE TABLE transactions (
  id BIGINT DEFAULT nextval ('id') NOT NULL,
  Version int4 NOT NULL,
  created timestamp NOT NULL,
  updated timestamp NOT NULL,
  picture_id int8,
  owner_global_id uuid NOT NULL,
  global_id uuid NOT NULL UNIQUE,
  sync_forced boolean NOT NULL,
  PRIMARY key (id)
);


CREATE TABLE audit.transactions_revisions (
  id BIGINT NOT NULL,
  REV int4 NOT NULL,
  REVTYPE int2 NOT NULL,
  owner_global_id uuid,
  OwnerGlobalID_Modified boolean,
  picture_id BIGINT,
  Picture_Modified boolean,
  PRIMARY key (id, REV)
);


CREATE TABLE audit.file_version_properties_revisions (
  id BIGINT NOT NULL,
  REV int4 NOT NULL,
  REVTYPE int2 NOT NULL,
  key varchar(255),
  Key_Modified boolean,
  VALUE varchar(255),
  Value_Modified boolean,
  POSITION int4,
  Position_Modified boolean,
  file_version_id BIGINT,
  FileVersion_Modified boolean,
  PRIMARY key (id, REV)
);


CREATE TABLE audit.file_versions_revisions (
  id BIGINT NOT NULL,
  REV int4 NOT NULL,
  REVTYPE int2 NOT NULL,
  extension varchar(255),
  Extension_Modified boolean,
  mime_type varchar(255),
  MimeType_Modified boolean,
  bytes_count int8,
  BytesCount_Modified boolean,
  sha512 varchar(255),
  SHA512_Modified boolean,
  file_id BIGINT,
  File_Modified boolean,
  Properties_Modified boolean,
  PRIMARY key (id, REV)
);


CREATE TABLE audit.files_revisions (
  id BIGINT NOT NULL,
  REV int4 NOT NULL,
  REVTYPE int2 NOT NULL,
  last_downloaded timestamp,
  LastDownloaded_Modified boolean,
  version_global_id uuid,
  VersionGlobalID_Modified boolean,
  version_permanent_url varchar(255),
  VersionPermanentUrl_Modified boolean,
  entity_global_id uuid,
  EntityGlobalID_Modified boolean,
  file_name varchar(255),
  FileName_Modified boolean,
  title varchar(255),
  Title_Modified boolean,
  description varchar(255),
  Description_Modified boolean,
  owner_global_id uuid,
  OwnerGlobalID_Modified boolean,
  uploader_id uuid,
  UploaderID_Modified boolean,
  downloads_count int8,
  DownloadsCount_Modified boolean,
  pattern_id BIGINT,
  Pattern_Modified boolean,
  Versions_Modified boolean,
  PRIMARY key (id, REV)
);


CREATE TABLE audit.REVINFO (REV serial, REVTSTMP timestamp, PRIMARY key (REV));


ALTER TABLE bank_accounts add CONSTRAINT FK_FDA74A2D FOREIGN key (currency_id) REFERENCES currencies;


ALTER TABLE bank_accounts add CONSTRAINT FK_8EE01756 FOREIGN key (bank_enterprise_id) REFERENCES bank_enterprises;


ALTER TABLE bank_enterprises add CONSTRAINT FK_80187FE8 FOREIGN key (logo_id) REFERENCES files;


ALTER TABLE clients add CONSTRAINT FK_68B4B6F2 FOREIGN key (latest_version_id) REFERENCES client_versions;


ALTER TABLE client_platforms add CONSTRAINT FK_6AD936A1 FOREIGN key (client_id) REFERENCES clients;


ALTER TABLE client_platforms add CONSTRAINT FK_A7C2A245 FOREIGN key (platform_id) REFERENCES platforms;


ALTER TABLE client_versions add CONSTRAINT FK_8A733FA6 FOREIGN key (client_id) REFERENCES clients;


ALTER TABLE endpoints_version_clients add CONSTRAINT FK_C2FB3FCD FOREIGN key (client_version_id) REFERENCES client_versions;


CREATE index files__version_global_id ON files (version_global_id);


ALTER TABLE files add CONSTRAINT FK_EAE00B32 FOREIGN key (pattern_id) REFERENCES file_patterns;


CREATE index file_versions__file ON file_versions (file_id);


ALTER TABLE file_versions add CONSTRAINT FK_5170269D FOREIGN key (file_id) REFERENCES files;


CREATE index file_version_properties__file_version ON file_version_properties (file_version_id);


ALTER TABLE file_version_properties add CONSTRAINT FK_218FA428 FOREIGN key (file_version_id) REFERENCES file_versions;


ALTER TABLE transactions add CONSTRAINT FK_7124626F FOREIGN key (picture_id) REFERENCES files;


ALTER TABLE audit.transactions_revisions add CONSTRAINT FK_B258E5A8 FOREIGN key (REV) REFERENCES audit.REVINFO;


ALTER TABLE audit.file_version_properties_revisions add CONSTRAINT FK_1E47D03D FOREIGN key (REV) REFERENCES audit.REVINFO;


ALTER TABLE audit.file_versions_revisions add CONSTRAINT FK_93560DD FOREIGN key (REV) REFERENCES audit.REVINFO;


ALTER TABLE audit.files_revisions add CONSTRAINT FK_EF80983B FOREIGN key (REV) REFERENCES audit.REVINFO;
create table bank_accounts (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	balance_last_update timestamp,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	owner_global_id uuid not null,
	currency varchar(255) not null,
	name varchar(255),
	balance_signed decimal(19, 5) not null,
	balance_absolute decimal(19, 5) not null,
	number varchar(255) not null,
	iban varchar(255) not null,
	customer_id varchar(255) not null,
	comment varchar(255) not null,
	bank_enterprise_id int8,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table bank_enterprises (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	name varchar(255) not null,
	bic varchar(255) not null,
	logo_id int8,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table clients (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	name varchar(255) not null,
	latest_version_id int8,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (name)
);

create table client_platforms (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	client_id int8 not null,
	platform_id int8 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (client_id, platform_id)
);

create table client_versions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	released timestamp not null,
	deprecation timestamp,
	expiration timestamp,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	client_id int8 not null,
	version_code varchar(255) not null,
	version_number int4 not null,
	version_key varchar(255) not null,
	download_link varchar(255) not null,
	changes varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (client_id, version_code),
	unique (client_id, version_number),
	unique (version_key)
);

create table endpoints_version_clients (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	endpoints_version int4 not null,
	client_version_id int8 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (endpoints_version, client_version_id)
);

create table platforms (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	name varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (name)
);

create table files (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	last_downloaded timestamp,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	version_global_id uuid not null,
	pattern_id int8 not null,
	entity_global_id uuid not null,
	file_name varchar(255) not null,
	title varchar(255) not null,
	description varchar(255) not null,
	owner_global_id uuid,
	uploader_id uuid not null,
	downloads_count int8 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (pattern_id, entity_global_id)
);

create table file_patterns (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	key varchar(255) not null unique,
	entity_type varchar(255) not null,
	property_name varchar(255) not null,
	extensions varchar(255) not null,
	max_length int8 not null,
	authorization_expression varchar(255) not null,
	download_mode varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table file_versions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	file_id int8 not null,
	extension varchar(255) not null,
	mime_type varchar(255) not null,
	bytes_count int8 not null,
	sha512 varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create table file_version_properties (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	file_version_id int8 not null,
	key varchar(255) not null,
	value varchar(255) not null,
	position int4 not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (file_version_id, key)
);

create table authorization_role_permissions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	role varchar(255) not null,
	permission varchar(255) not null,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id),
	unique (role, permission)
);

create table transactions (
	id BIGINT default nextval('id') not null,
	Version int4 not null,
	created timestamp not null,
	updated timestamp not null,
	deleted timestamp,
	owner_global_id uuid not null,
	picture_id int8,
	global_id uuid not null unique,
	sync_forced boolean not null,
	primary key (id)
);

create index bank_accounts__deleted on bank_accounts (deleted);

alter table
	bank_accounts
add
	constraint FK_8EE01756 foreign key (bank_enterprise_id) references bank_enterprises;

create index bank_enterprises__deleted on bank_enterprises (deleted);

alter table
	bank_enterprises
add
	constraint FK_80187FE8 foreign key (logo_id) references files;

create index clients__deleted on clients (deleted);

alter table
	clients
add
	constraint FK_68B4B6F2 foreign key (latest_version_id) references client_versions;

create index client_platforms__deleted on client_platforms (deleted);

alter table
	client_platforms
add
	constraint FK_6AD936A1 foreign key (client_id) references clients;

alter table
	client_platforms
add
	constraint FK_A7C2A245 foreign key (platform_id) references platforms;

create index client_versions__deleted on client_versions (deleted);

alter table
	client_versions
add
	constraint FK_8A733FA6 foreign key (client_id) references clients;

create index endpoints_version_clients__deleted on endpoints_version_clients (deleted);

alter table
	endpoints_version_clients
add
	constraint FK_C2FB3FCD foreign key (client_version_id) references client_versions;

create index platforms__deleted on platforms (deleted);

create index files__deleted on files (deleted);

create index files__version_global_id on files (version_global_id);

alter table
	files
add
	constraint FK_EAE00B32 foreign key (pattern_id) references file_patterns;

create index file_patterns__deleted on file_patterns (deleted);

create index file_versions__deleted on file_versions (deleted);

create index file_versions__file on file_versions (file_id);

alter table
	file_versions
add
	constraint FK_5170269D foreign key (file_id) references files;

create index file_version_properties__deleted on file_version_properties (deleted);

create index file_version_properties__file_version on file_version_properties (file_version_id);

alter table
	file_version_properties
add
	constraint FK_218FA428 foreign key (file_version_id) references file_versions;

create index authorization_role_permissions__deleted on authorization_role_permissions (deleted);

create index transactions__deleted on transactions (deleted);

alter table
	transactions
add
	constraint FK_7124626F foreign key (picture_id) references files;
INSERT INTO public.platforms
	(id, version, created, updated, deleted, name, global_id, sync_forced)
	VALUES (1, 1, now(), now(), null, 'WEB', gen_random_uuid(), false);

INSERT INTO public.clients
	(id, version, created, updated, deleted, name, latest_version_id, global_id, sync_forced)
	VALUES (2, 1, now(), now(), null, 'SWAGGER', null, gen_random_uuid(), false);

INSERT INTO 
	public.client_platforms (id, Version, created, updated, deleted, client_id, platform_id, global_id, sync_forced)
	VALUES(3, 1, now(), now(), null, 2, 1, gen_random_uuid(), false);

INSERT INTO public.client_versions
	(id, version, released, deprecation, expiration, created, updated, deleted, client_id, version_code, version_number, version_key, download_link, changes, global_id, sync_forced)
	VALUES (4, 1, now(), null, null, now(), now(), null, 2, '_', 1, 'SWAGGER#1', '', '', gen_random_uuid(), false);

INSERT INTO public.endpoints_version_clients(
	id, version, created, updated, deleted, endpoints_version, client_version_id, global_id, sync_forced)
	VALUES (5, 1, now(), now(), null, 1, 4, gen_random_uuid(), false);

UPDATE public.clients SET latest_version_id = 4 WHERE id= 2;
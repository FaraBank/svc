INSERT INTO public.platforms
	(id, version, created, updated, name, global_id, sync_forced)
VALUES 
	(1, 1, now(), now(), 'WEB', gen_random_uuid(), false),
	(2, 1, now(), now(), 'ANDROID', gen_random_uuid(), false),
	(3, 1, now(), now(), 'IOS', gen_random_uuid(), false);

INSERT INTO public.clients
	(id, version, created, updated, name, latest_version_id, global_id, sync_forced)
VALUES 
	(1, 1, now(), now(), 'SWAGGER', null, gen_random_uuid(), false),
	(2, 1, now(), now(), 'ADMIN', null, gen_random_uuid(), false),
	(3, 1, now(), now(), 'KMP@Android', null, gen_random_uuid(), false),
	(4, 1, now(), now(), 'KMP@iOS', null, gen_random_uuid(), false),
	(5, 1, now(), now(), 'KMP@Web', null, gen_random_uuid(), false);

INSERT INTO 
	public.client_platforms (id, Version, created, updated, client_id, platform_id, global_id, sync_forced)
VALUES
	(1, 1, now(), now(), 1, 1, gen_random_uuid(), false),
	(2, 1, now(), now(), 2, 1, gen_random_uuid(), false),
	(3, 1, now(), now(), 3, 2, gen_random_uuid(), false),
	(4, 1, now(), now(), 4, 3, gen_random_uuid(), false),
	(5, 1, now(), now(), 5, 1, gen_random_uuid(), false)
	;

INSERT INTO public.client_versions
	(id, version, released, deprecation, expiration, created, updated, client_id, version_code, version_number, version_key, download_link, changes, global_id, sync_forced)
VALUES 
	(1, 1, now(), null, null, now(), now(), 1, '_', 1, 'SWAGGER#1', '', '', gen_random_uuid(), false),
	(2, 1, now(), null, null, now(), now(), 2, '_', 1, 'ADMIN#1', '', '', gen_random_uuid(), false),
	(3, 1, now(), null, null, now(), now(), 3, '_', 1, 'KMP@Android#1', '', '', gen_random_uuid(), false),
	(4, 1, now(), null, null, now(), now(), 4, '_', 1, 'KMP@iOS#1', '', '', gen_random_uuid(), false),
	(5, 1, now(), null, null, now(), now(), 5, '_', 1, 'KMP@Web#1', '', '', gen_random_uuid(), false)
	;

INSERT INTO public.endpoints_version_clients(
	id, version, created, updated, endpoints_version, client_version_id, global_id, sync_forced)
VALUES 
	(1, 1, now(), now(), 1, 1, gen_random_uuid(), false),
	(2, 1, now(), now(), 1, 2, gen_random_uuid(), false),
	(3, 1, now(), now(), 1, 3, gen_random_uuid(), false),
	(4, 1, now(), now(), 1, 4, gen_random_uuid(), false),
	(5, 1, now(), now(), 1, 5, gen_random_uuid(), false)
	;

UPDATE public.clients SET latest_version_id = 1 WHERE id= 1;
UPDATE public.clients SET latest_version_id = 2 WHERE id= 2;
UPDATE public.clients SET latest_version_id = 3 WHERE id= 3;
UPDATE public.clients SET latest_version_id = 4 WHERE id= 4;
UPDATE public.clients SET latest_version_id = 5 WHERE id= 5;
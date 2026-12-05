-- synthetic staging data, no real users
create extension if not exists pgcrypto;
do $$ declare uid uuid; begin
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker0@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker0@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "محمود 0"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker0@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker0@mahara-staging.test', 'seeker', 'محمود 0') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'محاسب', 'Cairo', 0, array['Accounting','Excel','Financial Reporting','ERP','Taxation']::text[], 8000, 'hybrid','full', '{"name": "محمود 0"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker1@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker1@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "سارة 1"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker1@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker1@mahara-staging.test', 'seeker', 'سارة 1') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مندوب مبيعات', 'Giza', 1, array['Sales','Negotiation','Communication','CRM','Excel']::text[], 11000, 'hybrid','full', '{"name": "سارة 1"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker2@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker2@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "أحمد 2"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker2@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker2@mahara-staging.test', 'seeker', 'أحمد 2') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'أخصائي موارد بشرية', 'Alexandria', 2, array['Recruitment','Interviewing','HR Policies','Communication','Excel']::text[], 14000, 'hybrid','full', '{"name": "أحمد 2"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker3@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker3@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "منى 3"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker3@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker3@mahara-staging.test', 'seeker', 'منى 3') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مدرس', 'Mansoura', 3, array['Teaching','English','Communication','Leadership','Teamwork']::text[], 17000, 'hybrid','full', '{"name": "منى 3"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker4@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker4@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "كريم 4"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker4@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker4@mahara-staging.test', 'seeker', 'كريم 4') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'ممرض', 'Tanta', 4, array['Nursing','First Aid','Patient Care','Communication']::text[], 20000, 'hybrid','full', '{"name": "كريم 4"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker5@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker5@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "هدى 5"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker5@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker5@mahara-staging.test', 'seeker', 'هدى 5') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'منسق لوجستيات', 'Aswan', 5, array['Logistics','Shipping','Inventory Management','Purchasing','Excel']::text[], 23000, 'hybrid','full', '{"name": "هدى 5"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker6@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker6@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "عمرو 6"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker6@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker6@mahara-staging.test', 'seeker', 'عمرو 6') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مصمم جرافيك', 'Remote', 6, array['Photoshop','Figma','Canva','Photography','Video Editing']::text[], 26000, 'hybrid','full', '{"name": "عمرو 6"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker7@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker7@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "ياسمين 7"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker7@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker7@mahara-staging.test', 'seeker', 'ياسمين 7') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'محلل بيانات', 'Cairo', 7, array['SQL','Excel','Power BI','Statistics','Data Analysis']::text[], 29000, 'hybrid','full', '{"name": "ياسمين 7"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker8@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker8@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "حسام 8"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker8@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker8@mahara-staging.test', 'seeker', 'حسام 8') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مطور ويب', 'Giza', 8, array['JavaScript','React','Node.js','SQL','Git']::text[], 8000, 'hybrid','full', '{"name": "حسام 8"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker9@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker9@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "دينا 9"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker9@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker9@mahara-staging.test', 'seeker', 'دينا 9') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'خدمة عملاء', 'Alexandria', 9, array['Customer Support','Communication','CRM','Problem Solving','Excel']::text[], 11000, 'hybrid','full', '{"name": "دينا 9"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker10@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker10@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "محمود 10"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker10@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker10@mahara-staging.test', 'seeker', 'محمود 10') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'محاسب', 'Mansoura', 10, array['Accounting','Excel','Financial Reporting','ERP','Taxation']::text[], 14000, 'hybrid','full', '{"name": "محمود 10"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker11@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker11@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "سارة 11"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker11@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker11@mahara-staging.test', 'seeker', 'سارة 11') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مندوب مبيعات', 'Tanta', 0, array['Sales','Negotiation','Communication','CRM','Excel']::text[], 17000, 'hybrid','full', '{"name": "سارة 11"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker12@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker12@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "أحمد 12"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker12@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker12@mahara-staging.test', 'seeker', 'أحمد 12') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'أخصائي موارد بشرية', 'Aswan', 1, array['Recruitment','Interviewing','HR Policies','Communication','Excel']::text[], 20000, 'hybrid','full', '{"name": "أحمد 12"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker13@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker13@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "منى 13"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker13@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker13@mahara-staging.test', 'seeker', 'منى 13') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مدرس', 'Remote', 2, array['Teaching','English','Communication','Leadership','Teamwork']::text[], 23000, 'hybrid','full', '{"name": "منى 13"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker14@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker14@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "كريم 14"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker14@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker14@mahara-staging.test', 'seeker', 'كريم 14') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'ممرض', 'Cairo', 3, array['Nursing','First Aid','Patient Care','Communication']::text[], 26000, 'hybrid','full', '{"name": "كريم 14"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker15@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker15@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "هدى 15"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker15@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker15@mahara-staging.test', 'seeker', 'هدى 15') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'منسق لوجستيات', 'Giza', 4, array['Logistics','Shipping','Inventory Management','Purchasing','Excel']::text[], 29000, 'hybrid','full', '{"name": "هدى 15"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker16@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker16@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "عمرو 16"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker16@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker16@mahara-staging.test', 'seeker', 'عمرو 16') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مصمم جرافيك', 'Alexandria', 5, array['Photoshop','Figma','Canva','Photography','Video Editing']::text[], 8000, 'hybrid','full', '{"name": "عمرو 16"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker17@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker17@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "ياسمين 17"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker17@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker17@mahara-staging.test', 'seeker', 'ياسمين 17') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'محلل بيانات', 'Mansoura', 6, array['SQL','Excel','Power BI','Statistics','Data Analysis']::text[], 11000, 'hybrid','full', '{"name": "ياسمين 17"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker18@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker18@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "حسام 18"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker18@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker18@mahara-staging.test', 'seeker', 'حسام 18') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مطور ويب', 'Tanta', 7, array['JavaScript','React','Node.js','SQL','Git']::text[], 14000, 'hybrid','full', '{"name": "حسام 18"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker19@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker19@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "دينا 19"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker19@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker19@mahara-staging.test', 'seeker', 'دينا 19') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'خدمة عملاء', 'Aswan', 8, array['Customer Support','Communication','CRM','Problem Solving','Excel']::text[], 17000, 'hybrid','full', '{"name": "دينا 19"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker20@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker20@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "محمود 20"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker20@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker20@mahara-staging.test', 'seeker', 'محمود 20') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'محاسب', 'Remote', 9, array['Accounting','Excel','Financial Reporting','ERP','Taxation']::text[], 20000, 'hybrid','full', '{"name": "محمود 20"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker21@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker21@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "سارة 21"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker21@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker21@mahara-staging.test', 'seeker', 'سارة 21') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مندوب مبيعات', 'Cairo', 10, array['Sales','Negotiation','Communication','CRM','Excel']::text[], 23000, 'hybrid','full', '{"name": "سارة 21"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker22@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker22@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "أحمد 22"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker22@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker22@mahara-staging.test', 'seeker', 'أحمد 22') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'أخصائي موارد بشرية', 'Giza', 0, array['Recruitment','Interviewing','HR Policies','Communication','Excel']::text[], 26000, 'hybrid','full', '{"name": "أحمد 22"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker23@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker23@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "منى 23"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker23@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker23@mahara-staging.test', 'seeker', 'منى 23') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مدرس', 'Alexandria', 1, array['Teaching','English','Communication','Leadership','Teamwork']::text[], 29000, 'hybrid','full', '{"name": "منى 23"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker24@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker24@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "كريم 24"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker24@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker24@mahara-staging.test', 'seeker', 'كريم 24') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'ممرض', 'Mansoura', 2, array['Nursing','First Aid','Patient Care','Communication']::text[], 8000, 'hybrid','full', '{"name": "كريم 24"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker25@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker25@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "هدى 25"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker25@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker25@mahara-staging.test', 'seeker', 'هدى 25') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'منسق لوجستيات', 'Tanta', 3, array['Logistics','Shipping','Inventory Management','Purchasing','Excel']::text[], 11000, 'hybrid','full', '{"name": "هدى 25"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker26@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker26@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "عمرو 26"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker26@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker26@mahara-staging.test', 'seeker', 'عمرو 26') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مصمم جرافيك', 'Aswan', 4, array['Photoshop','Figma','Canva','Photography','Video Editing']::text[], 14000, 'hybrid','full', '{"name": "عمرو 26"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker27@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker27@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "ياسمين 27"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker27@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker27@mahara-staging.test', 'seeker', 'ياسمين 27') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'محلل بيانات', 'Remote', 5, array['SQL','Excel','Power BI','Statistics','Data Analysis']::text[], 17000, 'hybrid','full', '{"name": "ياسمين 27"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker28@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker28@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "حسام 28"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker28@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker28@mahara-staging.test', 'seeker', 'حسام 28') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'مطور ويب', 'Cairo', 6, array['JavaScript','React','Node.js','SQL','Git']::text[], 20000, 'hybrid','full', '{"name": "حسام 28"}'::jsonb) on conflict (user_id) do nothing;
  if not exists (select 1 from auth.users u where u.email = 'staging.seeker29@mahara-staging.test') then
    insert into auth.users (instance_id,id,aud,role,email,encrypted_password,email_confirmed_at,created_at,updated_at,raw_app_meta_data,raw_user_meta_data)
    values ('00000000-0000-0000-0000-000000000000', gen_random_uuid(), 'authenticated','authenticated', 'staging.seeker29@mahara-staging.test', crypt('Staging!2026', gen_salt('bf')), now(), now(), now(), '{"provider":"email","providers":["email"]}'::jsonb, '{"name": "دينا 29"}'::jsonb);
  end if;
  select id into uid from auth.users where email = 'staging.seeker29@mahara-staging.test' limit 1;
  insert into public.app_users (id,email,role,name) values (uid, 'staging.seeker29@mahara-staging.test', 'seeker', 'دينا 29') on conflict (id) do nothing;
  insert into public.profiles (user_id,title,city,years,skills,salary,mode,type,data) values (uid, 'خدمة عملاء', 'Giza', 7, array['Customer Support','Communication','CRM','Problem Solving','Excel']::text[], 23000, 'hybrid','full', '{"name": "دينا 29"}'::jsonb) on conflict (user_id) do nothing;
end $$;
insert into public.companies (name,city,is_sample) select 'شركة اختبار التوظيف','Cairo',true where not exists (select 1 from public.companies where is_sample);
insert into public.companies (name,city,is_sample) select 'Staging Test Co','Alexandria',true where (select count(*) from public.companies where is_sample) < 2;
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test accounting 0", "ar": "محاسب تجريبي 0"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Alexandria', 'remote', 'full', 0, 6000, 12000, array['Accounting','Excel','Financial Reporting','ERP','Taxation']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test accounting 0');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test sales 1", "ar": "مندوب مبيعات تجريبي 1"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Mansoura', 'onsite', 'full', 1, 6000, 16000, array['Sales','Negotiation','Communication','CRM','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test sales 1');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test hr 2", "ar": "أخصائي موارد بشرية تجريبي 2"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Tanta', 'onsite', 'full', 2, 6000, 20000, array['Recruitment','Interviewing','HR Policies','Communication','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test hr 2');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test teaching 3", "ar": "مدرس تجريبي 3"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Aswan', 'onsite', 'full', 3, 6000, 24000, array['Teaching','English','Communication','Leadership','Teamwork']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test teaching 3');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test nursing 4", "ar": "ممرض تجريبي 4"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Remote', 'onsite', 'full', 4, 6000, 28000, array['Nursing','First Aid','Patient Care','Communication']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test nursing 4');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test logistics 5", "ar": "منسق لوجستيات تجريبي 5"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Cairo', 'remote', 'full', 5, 6000, 32000, array['Logistics','Shipping','Inventory Management','Purchasing','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test logistics 5');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test design 6", "ar": "مصمم جرافيك تجريبي 6"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Giza', 'onsite', 'full', 0, 6000, 12000, array['Photoshop','Figma','Canva','Photography','Video Editing']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test design 6');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test data 7", "ar": "محلل بيانات تجريبي 7"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Alexandria', 'onsite', 'full', 1, 6000, 16000, array['SQL','Excel','Power BI','Statistics','Data Analysis']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test data 7');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test software 8", "ar": "مطور ويب تجريبي 8"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Mansoura', 'onsite', 'full', 2, 6000, 20000, array['JavaScript','React','Node.js','SQL','Git']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test software 8');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test support 9", "ar": "خدمة عملاء تجريبي 9"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Tanta', 'onsite', 'full', 3, 6000, 24000, array['Customer Support','Communication','CRM','Problem Solving','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test support 9');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test accounting 10", "ar": "محاسب تجريبي 10"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Aswan', 'remote', 'full', 4, 6000, 28000, array['Accounting','Excel','Financial Reporting','ERP','Taxation']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test accounting 10');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test sales 11", "ar": "مندوب مبيعات تجريبي 11"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Remote', 'onsite', 'full', 5, 6000, 32000, array['Sales','Negotiation','Communication','CRM','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test sales 11');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test hr 12", "ar": "أخصائي موارد بشرية تجريبي 12"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Cairo', 'onsite', 'full', 0, 6000, 12000, array['Recruitment','Interviewing','HR Policies','Communication','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test hr 12');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test teaching 13", "ar": "مدرس تجريبي 13"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Giza', 'onsite', 'full', 1, 6000, 16000, array['Teaching','English','Communication','Leadership','Teamwork']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test teaching 13');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test nursing 14", "ar": "ممرض تجريبي 14"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Alexandria', 'onsite', 'full', 2, 6000, 20000, array['Nursing','First Aid','Patient Care','Communication']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test nursing 14');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test logistics 15", "ar": "منسق لوجستيات تجريبي 15"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Mansoura', 'remote', 'full', 3, 6000, 24000, array['Logistics','Shipping','Inventory Management','Purchasing','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test logistics 15');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test design 16", "ar": "مصمم جرافيك تجريبي 16"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Tanta', 'onsite', 'full', 4, 6000, 28000, array['Photoshop','Figma','Canva','Photography','Video Editing']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test design 16');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test data 17", "ar": "محلل بيانات تجريبي 17"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Aswan', 'onsite', 'full', 5, 6000, 32000, array['SQL','Excel','Power BI','Statistics','Data Analysis']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test data 17');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test software 18", "ar": "مطور ويب تجريبي 18"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Remote', 'onsite', 'full', 0, 6000, 12000, array['JavaScript','React','Node.js','SQL','Git']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test software 18');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test support 19", "ar": "خدمة عملاء تجريبي 19"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Cairo', 'onsite', 'full', 1, 6000, 16000, array['Customer Support','Communication','CRM','Problem Solving','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test support 19');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test accounting 20", "ar": "محاسب تجريبي 20"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Giza', 'remote', 'full', 2, 6000, 20000, array['Accounting','Excel','Financial Reporting','ERP','Taxation']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test accounting 20');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test sales 21", "ar": "مندوب مبيعات تجريبي 21"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Alexandria', 'onsite', 'full', 3, 6000, 24000, array['Sales','Negotiation','Communication','CRM','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test sales 21');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test hr 22", "ar": "أخصائي موارد بشرية تجريبي 22"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Mansoura', 'onsite', 'full', 4, 6000, 28000, array['Recruitment','Interviewing','HR Policies','Communication','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test hr 22');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test teaching 23", "ar": "مدرس تجريبي 23"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Tanta', 'onsite', 'full', 5, 6000, 32000, array['Teaching','English','Communication','Leadership','Teamwork']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test teaching 23');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test nursing 24", "ar": "ممرض تجريبي 24"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Aswan', 'onsite', 'full', 0, 6000, 12000, array['Nursing','First Aid','Patient Care','Communication']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test nursing 24');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test logistics 25", "ar": "منسق لوجستيات تجريبي 25"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Remote', 'remote', 'full', 1, 6000, 16000, array['Logistics','Shipping','Inventory Management','Purchasing','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test logistics 25');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test design 26", "ar": "مصمم جرافيك تجريبي 26"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Cairo', 'onsite', 'full', 2, 6000, 20000, array['Photoshop','Figma','Canva','Photography','Video Editing']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test design 26');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test data 27", "ar": "محلل بيانات تجريبي 27"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Giza', 'onsite', 'full', 3, 6000, 24000, array['SQL','Excel','Power BI','Statistics','Data Analysis']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test data 27');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 0), '{"en": "Test software 28", "ar": "مطور ويب تجريبي 28"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Alexandria', 'onsite', 'full', 4, 6000, 28000, array['JavaScript','React','Node.js','SQL','Git']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test software 28');
insert into public.jobs (company_id,title,description,city,mode,type,min_years,salary_min,salary_max,skills,status,is_sample)
select (select id from public.companies where is_sample order by created_at limit 1 offset 1), '{"en": "Test support 29", "ar": "خدمة عملاء تجريبي 29"}'::jsonb, '{"en": "Synthetic staging job.", "ar": "وظيفة تجريبية."}'::jsonb, 'Mansoura', 'onsite', 'full', 5, 6000, 32000, array['Customer Support','Communication','CRM','Problem Solving','Excel']::text[], 'open', true
where not exists (select 1 from public.jobs where is_sample and title->>'en' = 'Test support 29');
select (select count(*) from public.profiles) as profiles, (select count(*) from public.jobs) as jobs, (select count(*) from public.app_users) as users;
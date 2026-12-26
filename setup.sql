
-- Admin email: ashimsapkota1928@gmail.com

create table notices(
 id bigint generated always as identity primary key,
 date date,
 bs text,
 office text not null,
 title text not null,
 body text not null,
 link text
);

alter table notices enable row level security;

grant select on notices to anon, authenticated;
grant insert, delete on notices to authenticated;

create policy "read"
on notices for select
using (true);

create policy "add"
on notices for insert
to authenticated
with check (
 auth.jwt()->>'email' = 'ashimsapkota1928@gmail.com'
);

create policy "remove"
on notices for delete
to authenticated
using (
 auth.jwt()->>'email' = 'ashimsapkota1928@gmail.com'
);

alter publication supabase_realtime add table notices;


insert into notices(date,bs,office,title,body,link) values
('2026-12-19',null,'Ministry of Foreign Affairs','Foreign Minister''s engagements in Syria (Day 1)','The Foreign Minister met Syrian leaders in Damascus and stressed the safety of UN peacekeepers.','https://mofa.gov.np/content/1950/press-release--engagements-of-the-hon--minister/'),

('2026-12-18',null,'Ministry of Foreign Affairs','Foreign Minister to visit Syria and Israel','The visit follows the 16 December strike on peacekeepers. It includes meeting injured Nepali personnel.','https://mofa.gov.np/content/1948/press-release-fm-visit-to-syria-and-israel/'),

('2026-12-16',null,'Ministry of Foreign Affairs','Condemnation of the attack on Nepali peacekeepers in Syria','The Government of Nepal condemned the attack and sent condolences to the bereaved families.','https://mofa.gov.np/content/1947/condemnation-of-the-heinous-attack/'),

('2026-12-02','2083 Mangsir 16','Public Service Commission','Information bulletin with vacancy notices','The Commission''s bulletin for candidates. Open the PDF for advertisements and instructions.','https://psc.gov.np/site_uploads/files/2083-8-16--315648627.pdf'),

('2026-09-07','2083 Bhadau 22','Inland Revenue Department','Booklet on tax exemptions under the Finance Act 2083','Information on tax exemptions, concessions and other provisions.','https://ird.gov.np/content/13632/economic-act--2083---information-booklet-on/'),

('2026-07-22','2083 Saun 6','Inland Revenue Department','Taxpayer incentive gift programme procedure','The working procedure for running the taxpayer incentive gift programme.','https://ird.gov.np/content/13584/taxpayer-incentive-gift-program-operating-procedures--2083/'),

('2026-07-16','2083 Asar 31','Inland Revenue Department','VAT on ride-sharing services','Public notice on how value added tax applies to ride-sharing services.','https://ird.gov.np/content/13580/public-notice---public-notice-regarding-value/'),

(null,'Apply by end of Poush 2083','Inland Revenue Office, Kalanki','Tax exemption and scheme under Finance Bill 2083','Taxpayers under this office are asked to apply by the end of Poush to use the facility.','https://ird.gov.np/content/13556/finance-bill--2083-exemptions-and-schemes/');

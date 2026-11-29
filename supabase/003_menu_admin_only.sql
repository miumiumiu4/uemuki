-- 003：筋トレメニュー表（menu_items）に種目や動画を「増やす・直す」のを見守り役だけにする
--
-- これまで：ログインした人ならだれでも種目を増やせて、自分が増やした種目の動画（video_url）も直せた。
-- これから：増やす・直す・消すのは見守り役（profiles.is_admin = true）だけ。見るのは今までどおりログインした人みんな。
--
-- 流し方：Supabase の SQL Editor に丸ごと貼って一度実行する（何度実行しても同じ結果になる）。
-- ※ 本番で流すのは、内容の OK をもらってから。
-- ※ すでに入っている種目は消さない（鍵だけを変える）。
-- 戻し方（元の決まりに戻すとき）：
--   drop policy if exists menu_insert on public.menu_items;
--   drop policy if exists menu_update on public.menu_items;
--   create policy menu_insert on public.menu_items for insert to authenticated with check (created_by = auth.uid());
--   create policy menu_update on public.menu_items for update to authenticated using (created_by = auth.uid() or public.is_admin());

drop policy if exists menu_insert on public.menu_items;
drop policy if exists menu_update on public.menu_items;

create policy menu_insert on public.menu_items for insert to authenticated
  with check (public.is_admin() and created_by = auth.uid());
create policy menu_update on public.menu_items for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

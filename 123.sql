DROP SCHEMA IF EXISTS public CASCADE;
CREATE SCHEMA public;

CREATE TABLE public."Мера реагирования" (
    "ID_Меры" integer NOT NULL,
    "Наименование" character varying(150) NOT NULL,
    "Тип_меры" character varying(50) NOT NULL,
    "Дата_выполнения" timestamp without time zone
);

CREATE TABLE public."Источник инцидента" (
    "ID_ИсточникаИнц" integer NOT NULL,
    "Наименование" character varying(100) NOT NULL,
    "Тип_источника" character varying(50) NOT NULL
);

CREATE TABLE public."Сотрудник" (
    "ID_Сотрудника" integer NOT NULL,
    "ФИО" character varying(100) NOT NULL,
    "Должность" character varying(100) NOT NULL,
    "Контакты" character varying(50) NOT NULL
);

CREATE TABLE public."Уязвимость" (
    "ID_Уязвимости" integer NOT NULL,
    "Тип_уязвимости" character varying(100) NOT NULL,
    "Версия_ПО" character varying(50),
    "Статус_исправления" character varying(30) NOT NULL,
    "Дата_последнего_изменения" timestamp without time zone
);

CREATE TABLE public."Инцидент" (
    "ID_Инцидента" integer NOT NULL,
    "Дата_время" timestamp without time zone NOT NULL,
    "Тип" character varying(100) NOT NULL,
    "Степень_угрозы" integer NOT NULL,
    "Состояние" character varying(30) NOT NULL,
    "Описание" text NOT NULL,
    "ID_Меры" integer,
    "ID_ИсточникаИнц" integer,
    "ID_Сотрудника" integer,
    "Дата_закрытия" timestamp without time zone,
    "last_modified" timestamp without time zone
);

CREATE TABLE public."Связь_Инцидент_Уязвимость" (
    "ID_Записи" integer NOT NULL,
    "ID_Инцидента" integer,
    "ID_Уязвимости" integer
);

CREATE SEQUENCE public."Лог_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

CREATE TABLE public."Incident_Log" (
    "ID_Лога" integer DEFAULT nextval('public."Лог_seq"'::regclass) NOT NULL,
    "ID_Инцидента" integer,
    "Действие" character varying(50),
    "Старое_состояние" character varying(30),
    "Новое_состояние" character varying(30),
    "Время_изменения" timestamp without time zone,
    "Пользователь" character varying(100)
);

INSERT INTO public."Мера реагирования" VALUES (1, 'Блокировка IP-адреса в WAF', 'Техническая', '2026-05-10 10:00:00');
INSERT INTO public."Мера реагирования" VALUES (2, 'Установка патча CMS', 'Техническая', '2026-05-11 14:00:00');

INSERT INTO public."Источник инцидента" VALUES (1, 'Cloudflare WAF', 'Система');
INSERT INTO public."Источник инцидента" VALUES (2, 'SOC Аналитик', 'Человек');

INSERT INTO public."Сотрудник" VALUES (1, 'Иванов Иван', 'Инженер ИБ', 'ivanov@websec.ru');
INSERT INTO public."Сотрудник" VALUES (2, 'Смирнов Алексей', 'Аналитик SOC', 'smirnov@websec.ru');

INSERT INTO public."Уязвимость" VALUES (1, 'SQL-инъекция', 'v1.5', 'Повторно открыта', '2026-05-13 09:00:00');
INSERT INTO public."Уязвимость" VALUES (2, 'XSS (Межсайтовый скриптинг)', 'v2.0', 'Открыто', '2026-05-02 11:00:00');

INSERT INTO public."Инцидент" VALUES (1, '2026-05-10 10:00:00', 'DDoS Атака (HTTP Flood)', 5, 'Завершен', 'Перегрузка веб-сервера', 1, 1, 1, '2026-05-10 12:00:00', '2026-05-10 12:00:00');
INSERT INTO public."Инцидент" VALUES (2, '2026-05-11 15:00:00', 'Кража данных БД', 4, 'Открыт', 'Попытка дампа таблицы users', 2, 2, 2, NULL, '2026-05-11 15:00:00');
INSERT INTO public."Инцидент" VALUES (10, '2026-05-14 10:00:00', 'DDoS атака', 3, 'Завершен', 'Тестовая атака', 1, 1, 1, NULL, '2026-05-14 10:05:00');
INSERT INTO public."Инцидент" VALUES (11, '2026-05-14 10:15:00', 'DDoS атака', 3, 'Открыт', 'Тестовая атака номер два', 1, 1, 1, NULL, '2026-05-14 10:15:00');

INSERT INTO public."Связь_Инцидент_Уязвимость" VALUES (1, 2, 1);
INSERT INTO public."Связь_Инцидент_Уязвимость" VALUES (10, 10, 1);

INSERT INTO public."Incident_Log" ("ID_Инцидента", "Действие", "Старое_состояние", "Новое_состояние", "Время_изменения", "Пользователь") VALUES (10, 'INSERT', NULL, 'Открыт', '2026-05-14 10:00:00', 'postgres');
INSERT INTO public."Incident_Log" ("ID_Инцидента", "Действие", "Старое_состояние", "Новое_состояние", "Время_изменения", "Пользователь") VALUES (10, 'UPDATE', 'Открыт', 'Завершен', '2026-05-14 10:05:00', 'postgres');
INSERT INTO public."Incident_Log" ("ID_Инцидента", "Действие", "Старое_состояние", "Новое_состояние", "Время_изменения", "Пользователь") VALUES (11, 'INSERT', NULL, 'Открыт', '2026-05-14 10:15:00', 'postgres');

ALTER TABLE ONLY public."Мера реагирования" ADD CONSTRAINT "Мера реагирования_pkey" PRIMARY KEY ("ID_Меры");
ALTER TABLE ONLY public."Источник инцидента" ADD CONSTRAINT "Источник инцидента_pkey" PRIMARY KEY ("ID_ИсточникаИнц");
ALTER TABLE ONLY public."Сотрудник" ADD CONSTRAINT "Сотрудник_pkey" PRIMARY KEY ("ID_Сотрудника");
ALTER TABLE ONLY public."Уязвимость" ADD CONSTRAINT "Уязвимость_pkey" PRIMARY KEY ("ID_Уязвимости");
ALTER TABLE ONLY public."Инцидент" ADD CONSTRAINT "Инцидент_pkey" PRIMARY KEY ("ID_Инцидента");
ALTER TABLE ONLY public."Связь_Инцидент_Уязвимость" ADD CONSTRAINT "Связь_Инцидент_Уязвимость_pkey" PRIMARY KEY ("ID_Записи");
ALTER TABLE ONLY public."Incident_Log" ADD CONSTRAINT "Incident_Log_pkey" PRIMARY KEY ("ID_Лога");

ALTER TABLE ONLY public."Инцидент" ADD CONSTRAINT "FK_Инцидент_Мера" FOREIGN KEY ("ID_Меры") REFERENCES public."Мера реагирования"("ID_Меры");
ALTER TABLE ONLY public."Инцидент" ADD CONSTRAINT "FK_Инцидент_Источник" FOREIGN KEY ("ID_ИсточникаИнц") REFERENCES public."Источник инцидента"("ID_ИсточникаИнц");
ALTER TABLE ONLY public."Инцидент" ADD CONSTRAINT "FK_Инцидент_Сотрудник" FOREIGN KEY ("ID_Сотрудника") REFERENCES public."Сотрудник"("ID_Сотрудника");

ALTER TABLE ONLY public."Связь_Инцидент_Уязвимость" ADD CONSTRAINT "FK_Связь_Инцидент" FOREIGN KEY ("ID_Инцидента") REFERENCES public."Инцидент"("ID_Инцидента") ON DELETE CASCADE;
ALTER TABLE ONLY public."Связь_Инцидент_Уязвимость" ADD CONSTRAINT "FK_Связь_Уязвимость" FOREIGN KEY ("ID_Уязвимости") REFERENCES public."Уязвимость"("ID_Уязвимости") ON DELETE CASCADE;

CREATE OR REPLACE FUNCTION public.func_avg_response_time(p_emp_id integer) RETURNS interval LANGUAGE sql AS $$
    SELECT AVG("Дата_закрытия" - "Дата_время") FROM public."Инцидент" WHERE "ID_Сотрудника" = p_emp_id AND "Дата_закрытия" IS NOT NULL;
$$;

CREATE OR REPLACE FUNCTION public.func_check_threat_level(p_inc_id integer) RETURNS boolean LANGUAGE sql AS $$
    SELECT CASE WHEN "Степень_угрозы" BETWEEN 1 AND 5 THEN TRUE ELSE FALSE END FROM public."Инцидент" WHERE "ID_Инцидента" = p_inc_id;
$$;

CREATE OR REPLACE FUNCTION public.func_count_incidents(p_start timestamp without time zone, p_end timestamp without time zone) RETURNS integer LANGUAGE sql AS $$
    SELECT COUNT(*)::integer FROM public."Инцидент" WHERE "Дата_время" BETWEEN p_start AND p_end;
$$;

CREATE OR REPLACE FUNCTION public.func_top_vulns() RETURNS TABLE(vuln_type character varying, usage_count bigint) LANGUAGE sql AS $$
    SELECT u."Тип_уязвимости", COUNT(s."ID_Записи") FROM public."Уязвимость" u JOIN public."Связь_Инцидент_Уязвимость" s ON u."ID_Уязвимости" = s."ID_Уязвимости" GROUP BY u."Тип_уязвимости";
$$;

CREATE OR REPLACE FUNCTION public.trg_func_audit() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO public."Incident_Log" ("ID_Инцидента", "Действие", "Новое_состояние", "Время_изменения", "Пользователь") VALUES (NEW."ID_Инцидента", 'INSERT', NEW."Состояние", CURRENT_TIMESTAMP, CURRENT_USER);
        RETURN NEW;
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO public."Incident_Log" ("ID_Инцидента", "Действие", "Старое_состояние", "Новое_состояние", "Время_изменения", "Пользователь") VALUES (NEW."ID_Инцидента", 'UPDATE', OLD."Состояние", NEW."Состояние", CURRENT_TIMESTAMP, CURRENT_USER);
        RETURN NEW;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION public.trg_func_threat() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF NEW."Степень_угрозы" < 1 OR NEW."Степень_угрозы" > 5 THEN
        NEW."Степень_угрозы" = 3; 
    END IF;
    RETURN NEW;
END;
$$;

CREATE OR REPLACE FUNCTION public.trg_func_no_delete() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF OLD."Состояние" != 'Завершен' AND OLD."Состояние" != 'Закрыт' THEN
        RAISE EXCEPTION 'Запрещено удалять незавершенный инцидент!';
    END IF;
    RETURN OLD;
END;
$$;

CREATE OR REPLACE FUNCTION public.trg_func_last_mod() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW."last_modified" = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;

CREATE OR REPLACE FUNCTION public.trg_func_last_mod_vuln_table() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW."Дата_последнего_изменения" = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;

CREATE OR REPLACE FUNCTION public.trg_func_vuln_status() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF (SELECT "Статус_исправления" FROM public."Уязвимость" WHERE "ID_Уязвимости" = NEW."ID_Уязвимости") = 'Исправлено' THEN
        UPDATE public."Уязвимость" SET "Статус_исправления" = 'Повторно открыта' WHERE "ID_Уязвимости" = NEW."ID_Уязвимости";
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trigger_audit AFTER INSERT OR UPDATE ON public."Инцидент" FOR EACH ROW EXECUTE FUNCTION public.trg_func_audit();
CREATE TRIGGER trigger_threat BEFORE INSERT OR UPDATE ON public."Инцидент" FOR EACH ROW EXECUTE FUNCTION public.trg_func_threat();
CREATE TRIGGER trigger_no_delete BEFORE DELETE ON public."Инцидент" FOR EACH ROW EXECUTE FUNCTION public.trg_func_no_delete();
CREATE TRIGGER trigger_last_mod BEFORE UPDATE ON public."Инцидент" FOR EACH ROW EXECUTE FUNCTION public.trg_func_last_mod();
CREATE TRIGGER trigger_last_mod_vuln BEFORE UPDATE ON public."Уязвимость" FOR EACH ROW EXECUTE FUNCTION public.trg_func_last_mod_vuln_table();
CREATE TRIGGER trigger_vuln_status BEFORE INSERT ON public."Связь_Инцидент_Уязвимость" FOR EACH ROW EXECUTE FUNCTION public.trg_func_vuln_status();

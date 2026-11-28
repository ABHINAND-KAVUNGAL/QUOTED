BEGIN;
ALTER TABLE public.quoted_quotations ADD COLUMN IF NOT EXISTS business_snapshot text NOT NULL DEFAULT '', ADD COLUMN IF NOT EXISTS contact_snapshot text NOT NULL DEFAULT '';
CREATE OR REPLACE FUNCTION public.quoted_save_v3(p_number text,p_business text,p_contact text,p_customer text,p_valid date,p_tax numeric,p_discount numeric,p_notes text,p_items jsonb) RETURNS uuid LANGUAGE plpgsql SECURITY INVOKER SET search_path = '' AS $$
DECLARE u uuid := auth.uid(); q uuid; c uuid; item jsonb;
BEGIN
IF u IS NULL THEN RAISE EXCEPTION 'Sign in required'; END IF;
IF trim(p_business)='' OR trim(p_customer)='' OR jsonb_typeof(p_items) <> 'array' OR jsonb_array_length(p_items) NOT BETWEEN 1 AND 200 THEN RAISE EXCEPTION 'Invalid quotation'; END IF;
INSERT INTO public.quoted_customers(user_id,name) VALUES(u,p_customer) RETURNING id INTO c;
INSERT INTO public.quoted_quotations(user_id,customer_id,quotation_number,business_snapshot,contact_snapshot,valid_until,tax_rate,discount_rate,notes) VALUES(u,c,p_number,p_business,p_contact,p_valid,p_tax,p_discount,p_notes) ON CONFLICT(user_id,quotation_number) DO UPDATE SET customer_id=excluded.customer_id,business_snapshot=excluded.business_snapshot,contact_snapshot=excluded.contact_snapshot,valid_until=excluded.valid_until,tax_rate=excluded.tax_rate,discount_rate=excluded.discount_rate,notes=excluded.notes RETURNING id INTO q;
DELETE FROM public.quoted_items WHERE quotation_id=q AND user_id=u;
FOR item IN SELECT value FROM jsonb_array_elements(p_items) LOOP
IF trim(coalesce(item->>'name',''))='' THEN RAISE EXCEPTION 'Missing description'; END IF;
INSERT INTO public.quoted_items(user_id,quotation_id,description,quantity,unit_price) VALUES(u,q,item->>'name',(item->>'qty')::numeric,(item->>'rate')::numeric);
END LOOP;
RETURN q;
END; $$;
REVOKE ALL ON FUNCTION public.quoted_save_v3(text,text,text,text,date,numeric,numeric,text,jsonb) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION public.quoted_save_v3(text,text,text,text,date,numeric,numeric,text,jsonb) TO authenticated;
COMMIT;

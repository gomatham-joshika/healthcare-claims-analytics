
-- Healthcare Claims Denial Analysis - SQL Queries
-- 1. Denial rate & revenue leakage by provider specialty
SELECT provider_specialty, COUNT(*) as total_claims,
       SUM(CASE WHEN outcome='denied' THEN 1 ELSE 0 END) as denied_claims,
       ROUND(100.0*SUM(CASE WHEN outcome='denied' THEN 1 ELSE 0 END)/COUNT(*),2) as denial_rate_pct,
       ROUND(SUM(CASE WHEN outcome='denied' THEN claim_amount_usd ELSE 0 END),2) as revenue_leaked
FROM claims GROUP BY provider_specialty ORDER BY revenue_leaked DESC;

-- 2. Prior authorization impact on denial rate
SELECT prior_auth_obtained, COUNT(*) as total_claims,
       ROUND(100.0*SUM(CASE WHEN outcome='denied' THEN 1 ELSE 0 END)/COUNT(*),2) as denial_rate_pct,
       ROUND(SUM(CASE WHEN outcome='denied' THEN claim_amount_usd ELSE 0 END),2) as revenue_leaked
FROM claims WHERE prior_auth_required=1 GROUP BY prior_auth_obtained;

-- 3. Denial category breakdown by revenue impact
SELECT denial_category, COUNT(*) as total_claims,
       ROUND(SUM(claim_amount_usd),2) as revenue_leaked
FROM claims WHERE outcome='denied' GROUP BY denial_category ORDER BY revenue_leaked DESC;

-- 4. Documentation completeness vs denial rate
SELECT CASE WHEN documentation_completeness>=0.8 THEN 'High' 
            WHEN documentation_completeness>=0.5 THEN 'Medium' ELSE 'Low' END as doc_quality,
       COUNT(*) as total_claims,
       ROUND(100.0*SUM(CASE WHEN outcome='denied' THEN 1 ELSE 0 END)/COUNT(*),2) as denial_rate_pct,
       ROUND(SUM(CASE WHEN outcome='denied' THEN claim_amount_usd ELSE 0 END),2) as revenue_leaked
FROM claims GROUP BY doc_quality;

-- 5. Top 10 CPT codes by revenue leaked
SELECT cpt_code, COUNT(*) as total_claims,
       ROUND(100.0*SUM(CASE WHEN outcome='denied' THEN 1 ELSE 0 END)/COUNT(*),2) as denial_rate_pct,
       ROUND(SUM(CASE WHEN outcome='denied' THEN claim_amount_usd ELSE 0 END),2) as revenue_leaked
FROM claims GROUP BY cpt_code ORDER BY revenue_leaked DESC LIMIT 10;

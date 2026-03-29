$urls = @(
    "https://www.vision2030.gov.sa/media/ud5micju/fsdp_eng.pdf",
    "https://www.sama.gov.sa/en-US/Documents/Financial_Sector_Development_Program_Annual_Report-2024-EN.pdf",
    "https://www.sama.gov.sa/en-US/Documents/Financial_Sector_Development_Program_Annual_Report-2023-EN.pdf",
    "https://www.vision2030.gov.sa/en/explore/programs/financial-sector-development-program",
    "https://www.centralbank.ae/media/mdupathy/cbuae-launches-a-financial-infrastructure-transformation-programme-to-accelerate-the-digital-transformation-of-the-financial-services-sector-en.pdf",
    "https://www.centralbank.ae/en/news-and-publications/news-and-insights/press-release/cbuae-launches-a-financial-infrastructure-transformation-programme-to-accelerate-the-digital-transformation-of-the-financial-services-sector/",
    "https://www.centralbank.ae/media/kaqlwo0h/cbuae-fsr-report_2025_en.pdf",
    "https://www.globalgovernmentfintech.com/uae-financial-infrastructure-transformation-programme-85-per-cent-complete/",
    "https://www.smefinanceforum.org/sites/default/files/Data%20Sites%20downloads/IFC%20Report_MAIN%20Final%203%2025.pdf",
    "https://www.smefinanceforum.org/data-sites/msme-finance-gap",
    "https://www.ifc.org/en/what-we-do/sector-expertise/financial-institutions/msme-finance",
    "https://www.mckinsey.com/industries/financial-services/our-insights/the-state-of-gcc-banking-an-exceptional-operating-environment",
    "https://www.mckinsey.com/industries/financial-services/our-insights/five-accelerators-for-corporate-and-investment-banking-in-the-gcc",
    "https://www.mckinsey.com/~/media/mckinsey/industries/financial%20services/our%20insights/global%20banking%20annual%20review%202024%20attaining%20escape%20velocity/gbar-2024-attaining-escape-velocity-f.pdf",
    "https://www.mckinsey.com/capabilities/tech-and-ai/how-we-help-clients/rewired-in-action/dbs-transforming-a-banking-leader-into-a-technology-leader",
    "https://www.dbs.com/newsroom/dbs_continues_to_be_studied_as_a_model_for_digital_transformation",
    "https://store.hbr.org/product/dbs-digital-transformation-to-best-bank-in-the-world/SMU816",
    "https://www.researchgate.net/publication/391997834_DBS_Digital_Transformation_to_Best_Bank_in_the_World",
    "https://www.emiratesnbd.com/en/media-center/emirates-nbd-announces-fy-2024-financial-results",
    "https://cdn.emiratesnbd.com/assets/pdf/2024/annual_report_2024.pdf",
    "https://live.theasianbanker.com/video/emirates-nbds-bold-digital-transformation-redefining-banking-for-the-digital-age",
    "https://www.emiratesnbd.com/en/investor-relations",
    "https://executive-moves.com/featured/the-road-ahead-for-banks-in-the-gcc-region-7-priorities-mckinsey/"
)

foreach ($url in $urls) {
    $segments = $url.Split('/')
    $filename = $segments[$segments.Length - 1]
    
    if ([string]::IsNullOrWhiteSpace($filename) -or $filename -eq "") {
        $filename = $segments[$segments.Length - 2] + ".html"
    }

    if (-not $filename.Contains(".")) {
        $filename = $filename + ".html"
    }

    $filename = [System.Web.HttpUtility]::UrlDecode($filename)
    if ($null -eq $filename) {
        $filename = $segments[$segments.Length - 1].Replace("%20", " ")
    }
    
    # clean invalid characters
    $filename = $filename -replace '[<>:"/\\|?*]', '_'

    if ((Test-Path $filename) -and (Get-Item $filename).Length -gt 10000) {
        Write-Host "Skipping $filename as it already exists and seems complete."
        continue
    }

    Write-Host "Downloading $filename from $url..."
    $ua = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
    try {
        curl.exe -sS -L -A $ua --connect-timeout 15 -m 120 -o $filename $url
        if ($LASTEXITCODE -eq 0) {
            Write-Host "Successfully downloaded $filename"
        } else {
            Write-Host "Failed to download $filename using curl"
        }
    } catch {
        Write-Host "Failed to execute curl for $url - $_"
    }
}
Write-Host "All downloads attempted."

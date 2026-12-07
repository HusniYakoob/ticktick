<?php

namespace Config;

use CodeIgniter\Config\BaseConfig;

class App extends BaseConfig
{
    public string $baseURL = 'https://ticktick.site/';
    
    // THIS WAS THE MISSING PIECE CAUSING THE FATAL ERROR
    public array $allowedHostnames = []; 

    public bool $CSPEnabled = false;

    public string $indexPage = '';
    public string $uriProtocol = 'REQUEST_URI';
    public string $defaultLocale = 'en';
    public bool $negotiateLocale = false;
    public array $supportedLocales = ['en'];
    
    // Set to your local time
    public string $appTimezone = 'Asia/Colombo'; 
    
    public string $charset = 'UTF-8';
    public bool $forceGlobalSecureRequests = false;
    public array $proxyIPs = [];
    public string $sessionDriver = 'CodeIgniter\\Session\\Handlers\\FileHandler';
    public string $sessionCookieName = 'ticktick_session';
    public int $sessionExpiration = 7200;
    
    // Use the constant correctly here (without the dot in .env)
    public string $sessionSavePath = WRITEPATH . 'session'; 
    
    public bool $sessionMatchIP = false;
    public int $sessionTimeToUpdate = 300;
    public bool $sessionRegenerateDestroy = false;
    public bool $cookieSecure = false;
    public bool $cookieHTTPOnly = true;
    public string $cookieSameSite = 'Lax';
    public bool $CSRFProtection = true;
    public string $CSRFTokenName = 'csrf_token_name';
    public string $CSRFHeaderName = 'X-CSRF-TOKEN';
    public string $CSRFCookieName = 'csrf_cookie_name';
    public int $CSRFExpire = 7200;
    public bool $CSRFRegenerate = false;
    public bool $CSRFRedirect = false;
    public string $CSRFSameSite = 'Lax';
}
<?php

namespace Config;

use CodeIgniter\Config\BaseConfig;

class Email extends BaseConfig
{
    public string $fromEmail  = 'hello@ticktick.site';
    public string $fromName   = 'Tick Tick Support';
    public string $recipients = '';

    public string $userAgent = 'CodeIgniter';

    /**
     * Protocol must be 'smtp' to use the Outgoing Server settings provided.
     */
    public string $protocol = 'smtp';

    public string $mailPath = '/usr/sbin/sendmail';

    /**
     * Outgoing Server from your settings: mail.ticktick.site
     */
    public string $SMTPHost = 'mail.ticktick.site';

    /**
     * SMTP requires authentication as per your cPanel note.
     */
    public string $SMTPAuthMethod = 'login';

    /**
     * Username: hello@ticktick.site
     */
    public string $SMTPUser = 'hello@ticktick.site';

    /**
     * Password: Use the email account’s password.
     */
    public string $SMTPPass = ''; // removed: set from the environment, never in code

    /**
     * SMTP Port: 465 (Secure SSL/TLS)
     */
    public int $SMTPPort = 465;

    public int $SMTPTimeout = 60;

    public bool $SMTPKeepAlive = false;

    /**
     * For Port 465, use 'ssl'.
     */
    public string $SMTPCrypto = 'ssl';

    public bool $wordWrap = true;
    public int $wrapChars = 76;
    public string $mailType = 'html';
    public string $charset = 'UTF-8';
    public bool $validate = false;
    public int $priority = 3;

    /**
     * CRLF and Newline must be \r\n for SMTP authentication to succeed.
     */
    public string $CRLF = "\r\n";
    public string $newline = "\r\n";

    public bool $BCCBatchMode = false;
    public int $BCCBatchSize = 200;
    public bool $DSN = false;
}
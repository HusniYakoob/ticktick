<?php
namespace App\Controllers;
use CodeIgniter\Controller;
use CodeIgniter\HTTP\CLIRequest;
use CodeIgniter\HTTP\IncomingRequest;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;
use App\Models\BrandModel;
abstract class BaseController extends Controller {
    protected $request;
    protected $helpers = ['url', 'form', 'filesystem'];
    protected $globalData = []; 
    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger) {
        parent::initController($request, $response, $logger);
        // 2. Fetch brands once for the entire site
        $brandModel = new BrandModel();
        $this->globalData['featured_brands'] = $brandModel->getFeaturedBrands();
    }

}

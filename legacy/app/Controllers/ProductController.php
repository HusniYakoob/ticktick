<?php
namespace App\Controllers;
use App\Models\BrandModel;
use App\Models\ProductModel;

class ProductController extends BaseController {

    public function index(): string {
        $pm = new ProductModel(); 
        $bm = new BrandModel();
        $bf = $this->request->getGet('brand');
        $currentBrand = null; 
        $products = [];

        if ($bf) {
            $currentBrand = $bm->where('slug',$bf)->first();
            $products = $currentBrand ? $pm->getProductsByBrand((int)$currentBrand['id']) : [];
        } else {
            $products = $pm->getAllWithBrand();
        }

        // Use array_merge to include the global footer brands
        $data = array_merge($this->globalData, [
            'title'        => 'All Timepieces — Tick Tick',
            'products'     => $products,
            'brands'       => $bm->orderBy('sort_order','ASC')->findAll(),
            'currentBrand' => $currentBrand,
        ]);

        return view('layouts/main', ['content' => view('products/index', $data), 'pageData' => $data]);
    }

    public function show(string $slug): string {
        $pm = new ProductModel();
        $product = $pm->getProductBySlug($slug);
        
        if (!$product) throw new \CodeIgniter\Exceptions\PageNotFoundException();

        $images = $pm->getProductImages((int)$product['id']);
        $waNum  = env('whatsapp.number','60123456789');
        $waUrl  = base_url('products/'.$product['slug']);
        $waTxt  = urlencode("Hello, I would like to inquire about:\nProduct: {$product['name']}\nModel: {$product['model']}\nLink: {$waUrl}");
        $waLink = "https://wa.me/{$waNum}?text={$waTxt}";

        // Use array_merge to include the global footer brands
        $data = array_merge($this->globalData, [
            'title'   => $product['name'] . ' — Tick Tick',
            'product' => $product,
            'images'  => $images,
            'waLink'  => $waLink
        ]);

        return view('layouts/main', ['content' => view('products/show', $data), 'pageData' => $data]);
    }
}
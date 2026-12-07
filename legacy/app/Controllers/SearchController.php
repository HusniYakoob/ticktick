<?php
namespace App\Controllers;
use App\Models\ProductModel;
class SearchController extends BaseController {
    public function live() {
        $q = trim((string)$this->request->getGet('q'));
        if (mb_strlen($q) < 2) return $this->response->setJSON(['results'=>[]]);
        $products = (new ProductModel())->searchProducts($q);
        $results = [];
        foreach ($products as $p) {
            $img = isset($p['primary_image']['image_path'])
                ? base_url('uploads/'.$p['primary_image']['image_path'])
                : base_url('assets/images/placeholder.svg');
            $results[] = [
                'name'       => $p['name'],
                'model'      => $p['model'],
                'brand_name' => $p['brand_name'],
                'url'        => base_url('products/'.$p['slug']),
                'image'      => $img,
            ];
        }
        return $this->response->setJSON(['results'=>$results]);
    }
}

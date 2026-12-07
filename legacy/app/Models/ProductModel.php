<?php
namespace App\Models;
use CodeIgniter\Model;
class ProductModel extends Model {
    protected $table          = 'products';
    protected $primaryKey     = 'id';
    protected $returnType     = 'array';
    protected $allowedFields  = ['brand_id','name','slug','model','description','is_featured','sort_order'];
    protected $useTimestamps  = true;
    protected $createdField   = 'created_at';
    protected $updatedField   = 'updated_at';

    private function withImages(array $products): array {
        foreach ($products as &$p) {
            $p['primary_image'] = $this->getPrimaryImage((int)$p['id']);
        }
        return $products;
    }

    public function getProductBySlug(string $slug): ?array {
        return $this->db->table('products p')
            ->select('p.*, b.name as brand_name, b.slug as brand_slug')
            ->join('brands b','b.id = p.brand_id')
            ->where('p.slug',$slug)->get()->getRowArray();
    }
    public function getProductImages(int $id): array {
        return $this->db->table('product_images')
            ->where('product_id',$id)
            ->orderBy('is_primary','DESC')->orderBy('sort_order','ASC')
            ->get()->getResultArray();
    }
    public function getPrimaryImage(int $id): ?array {
        $img = $this->db->table('product_images')
            ->where('product_id',$id)->where('is_primary',1)->get()->getRowArray();
        if (!$img) $img = $this->db->table('product_images')
            ->where('product_id',$id)->orderBy('sort_order','ASC')->limit(1)->get()->getRowArray();
        return $img;
    }
    public function getFeaturedProducts(): array {
        $rows = $this->db->table('products p')
            ->select('p.*, b.name as brand_name, b.slug as brand_slug')
            ->join('brands b','b.id = p.brand_id')
            ->where('p.is_featured',1)->orderBy('p.sort_order','ASC')
            ->get()->getResultArray();
        return $this->withImages($rows);
    }
    public function getProductsByBrand(int $brandId): array {
        $rows = $this->db->table('products p')
            ->select('p.*, b.name as brand_name, b.slug as brand_slug')
            ->join('brands b','b.id = p.brand_id')
            ->where('p.brand_id',$brandId)->orderBy('p.sort_order','ASC')
            ->get()->getResultArray();
        return $this->withImages($rows);
    }
    public function getAllWithBrand(): array {
        $rows = $this->db->table('products p')
            ->select('p.*, b.name as brand_name, b.slug as brand_slug')
            ->join('brands b','b.id = p.brand_id')
            ->orderBy('p.sort_order','ASC')->get()->getResultArray();
        return $this->withImages($rows);
    }
    public function searchProducts(string $q): array {
        $rows = $this->db->table('products p')
            ->select('p.*, b.name as brand_name, b.slug as brand_slug')
            ->join('brands b','b.id = p.brand_id')
            ->groupStart()
                ->like('p.name',$q)->orLike('p.model',$q)->orLike('b.name',$q)
            ->groupEnd()
            ->limit(8)->get()->getResultArray();
        return $this->withImages($rows);
    }
    public function generateSlug(string $name, int $excludeId = 0): string {
        $slug = strtolower(trim(preg_replace('/[^A-Za-z0-9-]+/','-',$name)));
        $orig = $slug; $i = 1;
        while (true) {
            $q = $this->where('slug',$slug);
            if ($excludeId) $q = $q->where('id !=',$excludeId);
            if ($q->countAllResults() === 0) break;
            $slug = $orig.'-'.$i++;
        }
        return $slug;
    }
}

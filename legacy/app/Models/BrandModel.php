<?php
namespace App\Models;
use CodeIgniter\Model;
class BrandModel extends Model {
    protected $table          = 'brands';
    protected $primaryKey     = 'id';
    protected $returnType     = 'array';
    protected $allowedFields  = ['name','slug','description','logo','is_featured','sort_order'];
    protected $useTimestamps  = true;
    protected $createdField   = 'created_at';
    protected $updatedField   = 'updated_at';

    public function getFeaturedBrands(): array {
        return $this->where('is_featured', 1)->orderBy('sort_order','ASC')->findAll();
    }
    public function getAllBrandsWithCount(): array {
        return $this->db->table('brands b')
            ->select('b.*, COUNT(p.id) as product_count')
            ->join('products p','p.brand_id = b.id','left')
            ->groupBy('b.id')
            ->orderBy('b.sort_order','ASC')
            ->get()->getResultArray();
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

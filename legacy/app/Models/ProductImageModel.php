<?php
namespace App\Models;
use CodeIgniter\Model;
class ProductImageModel extends Model {
    protected $table         = 'product_images';
    protected $primaryKey    = 'id';
    protected $returnType    = 'array';
    protected $allowedFields = ['product_id','image_path','is_primary','sort_order'];
    protected $useTimestamps = false;

    public function deleteImageFile(int $imageId) {
    // 1. Find the image record first
    $image = $this->find($imageId);

    if ($image) {
        // 2. Build the absolute path to the file
        $path = FCPATH . 'uploads/' . $image['image_path'];

        // 3. Delete physical file from server
        if (file_exists($path) && is_file($path)) {
            unlink($path);
        }

        // 4. Delete the row from the database (The missing step!)
        $this->delete($imageId);
    }
}

}

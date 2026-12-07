<?php
namespace App\Models;
use CodeIgniter\Model;
class UserModel extends Model {
    protected $table          = 'users';
    protected $primaryKey     = 'id';
    protected $returnType     = 'array';
    protected $allowedFields  = ['username','email','password','role','is_active'];
    protected $useTimestamps  = true;
    protected $createdField   = 'created_at';
    protected $updatedField   = 'updated_at';

    public function findByUsername(string $u): ?array {
        return $this->where('username',$u)->where('is_active',1)->first();
    }
    public function verifyPassword(string $pass, string $hash): bool {
        return password_verify($pass,$hash);
    }
    public function hashPassword(string $pass): string {
        return password_hash($pass, PASSWORD_BCRYPT, ['cost'=>12]);
    }
}

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Product</title>
    <!-- Bootstrap 4.5 CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #6c5ce7;
            --secondary-color: #a29bfe;
            --accent-color: #fd79a8;
            --success-color: #00b894;
            --light-color: #f8f9fa;
            --dark-color: #343a40;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            font-family: 'Poppins', sans-serif;
            padding: 40px 0;
        }
        
        .container {
            perspective: 1000px;
        }
        
        .card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transform-style: preserve-3d;
            transform: rotateY(5deg) rotateX(2deg);
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            background: linear-gradient(to bottom right, rgba(255,255,255,0.9), rgba(255,255,255,0.7));
            backdrop-filter: blur(10px);
        }
        
        .card:hover {
            transform: rotateY(0) rotateX(0) translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .card-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%) !important;
            border-bottom: none;
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
        }
        
        .card-header:after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent 25%, rgba(255,255,255,0.1) 50%, transparent 75%);
            background-size: 400% 400%;
            animation: shimmer 3s infinite;
            opacity: 0.5;
        }
        
        @keyframes shimmer {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        
        .card-header h4 {
            font-weight: 600;
            letter-spacing: 0.5px;
            position: relative;
            z-index: 1;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.2);
        }
        
        .card-body {
            padding: 2.5rem;
        }
        
        .form-group label {
            font-weight: 500;
            color: var(--dark-color);
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
        }
        
        .form-group label i {
            margin-right: 8px;
            color: var(--primary-color);
        }
        
        .form-control {
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 12px 15px;
            transition: all 0.3s ease;
            background-color: rgba(255,255,255,0.8);
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(108, 92, 231, 0.25);
            transform: translateY(-2px);
        }
        
        .btn-success {
            background: linear-gradient(135deg, var(--success-color) 0%, #55efc4 100%);
            border: none;
            border-radius: 50px;
            padding: 12px 30px;
            font-weight: 500;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            box-shadow: 0 4px 15px rgba(0, 184, 148, 0.3);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .btn-success:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 184, 148, 0.4);
        }
        
        .btn-success:active {
            transform: translateY(1px);
        }
        
        .btn-success:after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent 25%, rgba(255,255,255,0.3) 50%, transparent 75%);
            background-size: 400% 400%;
            opacity: 0;
            transition: opacity 0.5s ease;
        }
        
        .btn-success:hover:after {
            opacity: 1;
            animation: shimmer 2s infinite;
        }
        
        .back-btn {
            position: absolute;
            top: 20px;
            left: 20px;
            color: white;
            font-size: 1.2rem;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            transform: translateX(-3px);
            color: white;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white text-center">
            <a href="javascript:history.back()" class="back-btn">
                <i class="fas fa-arrow-left"></i>
            </a>
            <h4 class="mb-0"><i class="fas fa-edit mr-2"></i>Edit Product</h4>
        </div>
        <div class="card-body">
            <form action="UpdateProductServlet" method="post">
                <input type="hidden" name="productId" value="${productId}">
                
                <div class="form-group">
                    <label for="productName"><i class="fas fa-tag"></i>Product Name</label>
                    <input type="text" class="form-control" id="productName" name="productName" value="${productName}" required>
                </div>

                <div class="form-group">
                    <label for="price"><i class="fas fa-rupee-sign"></i>Price (₹)</label>
                    <input type="number" class="form-control" id="price" name="price" value="${price}" step="0.01" required>
                </div>

                <div class="form-group">
                    <label for="category"><i class="fas fa-layer-group"></i>Category</label>
                    <input type="text" class="form-control" id="category" name="category" value="${category}" required>
                </div>

                <div class="form-group">
                    <label for="qty"><i class="fas fa-boxes"></i>Quantity</label>
                    <input type="number" class="form-control" value="${qty}" id="qty" name="qty" required>
                </div>

                <div class="form-group">
                    <label for="brand"><i class="fas fa-copyright"></i>Brand</label>
                    <input type="text" class="form-control" value="${brand}" id="brand" name="brand" required>
                </div>

                <div class="form-group">
                    <label for="rating"><i class="fas fa-star"></i>Rating (1-5)</label>
                    <input type="number" class="form-control" value="${rating}" id="rating" name="rating" min="1" max="5" required>
                </div>

                <div class="text-center mt-4">
                    <button type="submit" class="btn btn-success">
                        <i class="fas fa-save mr-2"></i>Update Product
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Bootstrap JS and dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<script>
    // Add animation to form elements when page loads
    $(document).ready(function() {
        $(".form-group").each(function(i) {
            $(this).css({
                "opacity": "0",
                "transform": "translateY(20px)"
            }).delay(i * 150).animate({
                opacity: 1,
                transform: "translateY(0)"
            }, 400);
        });
    });
</script>
</body>
</html>
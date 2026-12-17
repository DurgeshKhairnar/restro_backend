import Product from '../db/productSchema.js';
import Category from '../db/categorySchema.js';
import uploadCloudinery from '../utility/cloudnery.js';
import mongoose from 'mongoose';



export const addProduct = async (req, res) => {
    try {
        console.log('BODY:', req.body);
console.log('FILES:', req.files);
        // 1. Get data from request body
        const { productName, categoryName, price } = req.body;

        // 2. Validate fields
        if (
            !productName?.trim() ||
            !categoryName?.trim() ||
            price === undefined ||
            price === null ||
            price === ''
        ) {
            return res.status(400).json({
                success: false,
                message: 'All fields are required'
            });
        }

        // 3. Validate price
        const productPrice = Number(price);

        if (!Number.isFinite(productPrice) || productPrice < 0) {
            return res.status(400).json({
                success: false,
                message: 'Please enter a valid price'
            });
        }

        // 4. Find category
        const category = await Category.findOne({
            categoryName: categoryName.trim()
        });

        if (!category) {
            return res.status(404).json({
                success: false,
                message: 'Category not found'
            });
        }

        // 5. Get product image
        const productImage = req.files?.productImage?.[0]?.path;
        
        if (!productImage) {
            return res.status(400).json({
                success: false,
                message: 'Product image is required'
            });
        }

        // 6. Upload image to Cloudinary
        const cloudinaryImage = await uploadCloudinery(productImage);

        if (!cloudinaryImage?.url) {
            return res.status(500).json({
                success: false,
                message: 'Image upload failed'
            });
        }

        // 7. Create product
        const product = await Product.create({
            userId: req.user._id,
            productImage: cloudinaryImage.url,
            productName: productName.trim(),
            categoryId: category._id,
            price: productPrice
        });

        // 8. Send success response
        return res.status(201).json({
            success: true,
            message: 'Product added successfully',
            data: {
                ...product.toObject(),
                categoryName: category.categoryName
            }
        });

    } catch (e) {

        console.error('addProduct error:', e);

        // Handle duplicate product
        if (e.code === 11000) {
            return res.status(409).json({
                success: false,
                message: 'Product already exists'
            });
        }

        return res.status(500).json({
            success: false,
            message: 'Internal server error'
        });
    }
};

export const getProduct = async(req,res) => {
    try{
            console.log('call');

            const product = await Product.find({userId:req.user._id}).populate('categoryId' , 'categoryName').select('-__v');

            const response = product.map((item) => ({
                   _id: item._id,
                    productImage: item.productImage,
                    productName: item.productName,
                    categoryName: item.categoryId?.categoryName,
                    price: item.price,
            }));

            return res.status(200).json({
                success:true,
                message:'get all products',
                data:response,
            })
        
    }catch (e){
          return res.status(404).json({message:`${e.message}`})
    }
}
export const updateProduct = async (req, res) => {
    try {

        const { productName, categoryName, price } = req.body;
        const { id } = req.params;

        // 1. Find existing product
        const existingProduct = await Product.findById(id);

        if (!existingProduct) {
            return res.status(404).json({
                success: false,
                message: 'Product not found'
            });
        }

        // 2. Find category
        const category = await Category.findOne({
            categoryName: categoryName?.trim()
        });

        if (!category) {
            return res.status(404).json({
                success: false,
                message: 'Category not found'
            });
        }

        // 3. Keep existing image
        let imageUrl = existingProduct.productImage;

        // 4. Check if new image uploaded
        const newImage = req.files?.productImage?.[0]?.path;

        if (newImage) {
            const cloudinaryImage = await uploadCloudinery(newImage);

            if (!cloudinaryImage?.url) {
                return res.status(500).json({
                    success: false,
                    message: 'Image upload failed'
                });
            }

            imageUrl = cloudinaryImage.url;
        }

        // 5. Update product
        const updatedProduct = await Product.findByIdAndUpdate(
            id,
            {
                productName: productName?.trim(),
                categoryId: category._id,
                price: Number(price),
                productImage: imageUrl
            },
            { new: true, runValidators: true }
        );

        return res.status(200).json({
            success: true,
            message: 'Product updated successfully',
            data: {
                ...updatedProduct.toObject(),
                categoryName: category.categoryName
            }
        });

    } catch (error) {
        console.error('updateProduct error:', error);

        return res.status(500).json({
            success: false,
            message: 'Internal server error'
        });
    }
};

export const deleteProduct = async(req,res) => {
    try{

        const { id } = req.params;

        console.log(id);

        if(!id){
            return res.status(404).json({success:false,message:'Id not found'})
        }

        const deleteProduct = await Product.findByIdAndDelete(id);

        return res.status(204)
        .json({
            success:true,
            message:'Product delete successfully',
            data:deleteProduct
        })

    }catch (e){
        return res.status(500).json({success:false,message:'Interanl server error'})
    }
}
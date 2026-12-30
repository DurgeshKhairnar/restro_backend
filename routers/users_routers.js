import {Router} from 'express';
import userController from '../controller/auth_controller.js';
import verifyJWT from '../middleware/user.middleware.js';
const { registerUser , loginUser , checkVerifyToken , logout , resetPassword, getRefreshAccessToken } = userController;
import { addProduct ,getProduct , updateProduct , deleteProduct } from '../controller/product_controller.js';

import { addProfileInfo } from '../controller/profile_controller.js';

import categoryController from '../controller/category_controller.js';
const { addCategory , getAllCategory , updateCategory , deleteCategory} = categoryController;
import { createTable, getTables } from '../controller/table_controller.js';
import { createBooking , getAllBooking} from '../controller/tableBooking_controller.js';
import { createOrders, getOrders , checkInOrder , updateOrders} from '../controller/ordersController.js';

import { upload } from '../middleware/fileUpload.middleware.js';
const router = Router();

const image = upload.fields([{name:'productImage',maxCount:1}]);
const categoryImage = upload.fields([{name:'categoryImage',maxCount:1}]);

router.route('/registerUser').post(registerUser);
router.route('/loginUser').post(loginUser);
router.route('/check').get(checkVerifyToken);
router.route('/logout').get(verifyJWT,logout);
router.route('/resetPassword').post(verifyJWT,resetPassword);
router.route('/refreshToken').post(getRefreshAccessToken);


router.route('/addcategory').post(verifyJWT,categoryImage,addCategory);
router.route('/getAllcategory').get(verifyJWT,getAllCategory);
router.route('/updateCategory/:id').put(verifyJWT,categoryImage,updateCategory)
router.route('/deleteCategory/:id').delete(verifyJWT,deleteCategory);

router.route('/addProducts').post(verifyJWT,image,addProduct);
router.route('/getAllProducts').get(verifyJWT,getProduct);
router.route('/updateProduct/:id').put(verifyJWT,image,updateProduct);
router.route('/deleteProduct/:id').delete(verifyJWT,deleteProduct);

router.route('/createTable').post(verifyJWT,createTable);
router.route('/getTables').get(verifyJWT,getTables);

router.route('/createBooking').post(verifyJWT,createBooking);
router.route('/getAllBooking').get(verifyJWT,getAllBooking);

router.route('/createOrder').post(verifyJWT,createOrders);
router.route('/getOrders').get(verifyJWT,getOrders);
router.route('/check-InOrders/:id').patch(verifyJWT,checkInOrder);
router.route('/updateOrder/:id').put(verifyJWT,updateOrders)

router.route('/addProfileInfo').post(verifyJWT,addProfileInfo);



export default router;
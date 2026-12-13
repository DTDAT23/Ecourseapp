import axios from "axios";

const BASE_URL='https://cs2401ecourseapp.onrender.com/';

export const endpoint={
    'categories':'/categories/',
    'course':'/course/'
}

export default axios.create({
    baseURL:BASE_URL
})
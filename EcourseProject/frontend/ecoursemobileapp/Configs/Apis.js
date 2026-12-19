import axios from "axios";

const BASE_URL='https://ecourseapp.onrender.com';

export const endpoint={
    'categories': '/categories/',
    'courses': '/courses/'
}

export default axios.create({
    baseURL: BASE_URL
})
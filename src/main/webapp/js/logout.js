function logout() {
           fetch('LogoutServlet', { method: 'GET' })  // Call LogoutServlet to clear session
               .then(() => {
                   window.location.replace('login.jsp');
               });
       }
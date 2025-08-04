









<style>

 /*************************************referral code*****************************************************************/
        /* Styling for the share button and options */
        .share-button {
            background-color: #17a2b8;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
        }

        .share-options {
            display: none;
            position: absolute;
            background-color: #fff;
            border: 1px solid #ccc;
            padding: 10px;
            border-radius: 5px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            top: 50%;
            left: 10%;
            right: 10px;
            z-index: 1000;
        }

        .share-options .btn_share {
            background-color: #f1f1f1;
            border: none;
            padding: 10px;
            margin: 5px;
            border-radius: 5px;
            cursor: pointer;
        }
        #btn_share {
            background-color: #f1f1f1;
        }

        .share-options .btn_share:hover {
            background-color: #ddd;
        }

</style>



<!--- footer start ---->
<section>
<footer style="padding:1px;">
<br>
<div class="container-fluid" id="foo">
    <div class="row" >
    
    <div class="col-md-2">
    <br><br>
     <h2 style="font-size:22px;">Srovick Team Management Pvt Ltd</h2>

    </div>
        <div class="col-lg-2">
                  <br>
            <h4 class="colbyf"><b>Quick Links</b></h4>
                  <div class="textwidget">
	                <ul>
	                    <h6 id="linespacingfooter"><a href="index.jsp" style="color:#fff;font-size:14px;">Home</a></h6>
	                    <h6 id="linespacingfooter"><a href="services.jsp" style="color:#fff;font-size:14px">Services</a></h6>
	                    <h6 id="linespacingfooter"><a href="about.jsp" style="color:#fff;font-size:14px">About Us</a></h6>
	                    <h6 id="linespacingfooter"><a href="LearnTrack.jsp" style="color:#fff;font-size:14px">Learn Track</a></h6>
	                    <h6 id="linespacingfooter"><a href="contact.jsp" style="color:#fff;font-size:14px">Contact Us</a></h6>
	                </ul>
                  </div>
        </div>
        <div class="col-lg-1">
            <br>
            <h4 class="colbyf"><b>Domains</b></h4>
            <div class="textwidget">
                 <ul>
                    <h6 id="linespacingfooter"><a href="sql.jsp" style="color:#fff;font-size:14px">Sql</a></h6>
                    <h6 id="linespacingfooter"><a href="aws.jsp" style="color:#fff;font-size:14px">Aws</a></h6>
                    <h6 id="linespacingfooter"><a href="fullstack.jsp" style="color:#fff;font-size:14px">Fullstack</a></h6>
                    <h6 id="linespacingfooter"><a href="data_analysis.jsp" style="color:#fff;font-size:14px">Data Analysis</a></h6>
                     <h6 id="linespacingfooter"><a href="ios.jsp" style="color:#fff;font-size:14px">iOS</a></h6>
                      <h6 id="linespacingfooter"><a href="react.jsp" style="color:#fff;font-size:14px">React</a></h6>
                </ul>
            </div>

        </div>
        
        <div class="col-lg-2">
            <br>
            <div class="textwidget" id="textwidget">
                 <ul class="courses_four" style="margin-top:15%;margin-left:-37%">
                    <h6 id="linespacingfooter"><a href="cyber.jsp" style="color:#fff;font-size:14px">Cyber Security</a></h6>
                    <h6 id="linespacingfooter"><a href="testing.jsp" style="color:#fff;font-size:14px">Testing</a></h6>
                    <h6 id="linespacingfooter"><a href="tableau.jsp" style="color:#fff;font-size:14px">Tableau</a></h6>
                    <h6 id="linespacingfooter"><a href="python.jsp" style="color:#fff;font-size:14px">Python</a></h6>
                     <h6 id="linespacingfooter"><a href="data_science.jsp" style="color:#fff;font-size:14px">Data Science</a></h6>
                    <h6 id="linespacingfooter"><a href="devops.jsp" style="color:#fff;font-size:14px">DevOps</a></h6>
                </ul>
            </div>

        </div>

        <div class="col-lg-2">
            <br>
            <h4 class="colbyf"><b>Legal & Policies</b></h4>
           <div class="textwidget">
                <ul>
                    <h6 id="linespacingfooter"><a href="pdf/terms.jsp" style="color:#fff;font-size:14px;">Terms&Conditions</a></h6>
                    <h6 id="linespacingfooter"><a href="pdf/privacy.jsp" style="color:#fff;font-size:14px">Privacy Policy</a></h6>
                    <h6 id="linespacingfooter"><a href="pdf/refund.jsp" style="color:#fff;font-size:14px">Refund Policy</a></h6>
                    <h6 id="linespacingfooter"><a href="pdf/shipping.jsp" style="color:#fff;font-size:14px">Shipping Policy</a></h6>
                </ul>
            </div>
           
        </div>

        <div class="col-lg-3">
            <br>
            <h4 class="colbyf"><b>Contact Info</b></h4>
            <div class='column dt-sc-one-fourth ' id="foo">
              <ul>
                <h6 id="linespacingfooter"> Hyderabad, Telangana, India.</h6>
                <h6 id="linespacingfooter"><a href="mailto:srovickteammanagementpvtltd@gmail.com">srovickteammanagementpvtltd@gmail.com</a></h6>
                <h6 id="linespacingfooter"><a href="tel:+914031503172"> Phone: +91-4031503172</a>,<a href="tel:+919281421615"> +91 9281421615</a></h6>
                
					    <!------------- ----------------------referral code ------------------------------>
					
					    <%
					    // Access session attributes
					    String userEmail = (String) session.getAttribute("userEmail");
					    String referralCode = (String) session.getAttribute("referralCode");
					    String baseUrl = request.getRequestURL().toString().replace(request.getRequestURI(), "");
					    Integer referralCount = (Integer) session.getAttribute("referralCount");
					    %>
					
					<!-- Display referral code -->
					
					<p style="color:#f73a0c"><b>Invite friends, get rewards share your code: <%= referralCode %></b></p>
					
					<!-- Share button -->
					<button class="share-button" onclick="toggleShareOptions()">Share
					<i class='fas fa-infinity' style='font-size:12px; transform: rotate(150deg);'></i>
					
					</button>
					
					<a href="https://play.google.com/store/apps/details?id=com.zikki.app">
					<button class="share-button">Download App
					</button>
					</a>
					
					
					<!-- Share options (hidden by default) -->
					<div class="share-options" id="shareOptions">
					     <i class="fa fa-copy btn_share" onclick="copyLink()" style="font-size:24px;color:#17a2b8"></i>
                        <i class="fa fa-whatsapp btn_share" onclick="shareToWhatsApp()" style="font-size:24px;color:green"></i>
                        <i class="fa fa-telegram btn_share" onclick="shareToTelegram()" style="font-size:24px;color:#3b82fe"></i>
                        <i class="fa fa-instagram btn_share" id="btn_share" onclick="shareToInstagram()" style="font-size:24px; color: transparent; background: linear-gradient(45deg, #F56040, #D10070, #8A3AB9, #FD1D1D); -webkit-background-clip: text;"></i>

                       
                        
					    <!-- <button onclick="shareToWhatsApp()">WhatsApp</button>
					    <button onclick="shareToTelegram()">Telegram</button>
					    <button onclick="shareToInstagram()">Instagram</button>
					    <button onclick="copyLink()">Copy Link</button> -->
					</div>
					
					
					<script>
					// This will be passed from JSP to JavaScript dynamically
					   var baseUrl = "<%= baseUrl %>";
					   var referralCode = "<%= referralCode %>";
					   var referralLink = baseUrl + "/registration.jsp?referral_code=" + referralCode;

					   // Set the referral link on the page dynamically
					   document.getElementById("referralLink").innerText = referralLink;
					   document.getElementById("referralLink").href = referralLink;

					   // Toggle the visibility of the share options
					   function toggleShareOptions() {
					       var options = document.getElementById('shareOptions');
					       options.style.display = options.style.display === 'block' ? 'none' : 'block';
					   }

					   // Share via WhatsApp
					   function shareToWhatsApp() {
					       var message = "Check out this referral link: " + referralLink;
					       var url = "https://wa.me/?text=" + encodeURIComponent(message);
					       window.open(url, "_blank");
					   }

					   // Share via Telegram
					   function shareToTelegram() {
					       var message = "Check out this referral link: " + referralLink;
					       var url = "https://t.me/share/url?url=" + encodeURIComponent(referralLink) + "&text=" + encodeURIComponent(message);
					       window.open(url, "_blank");
					   }

					   // Share via Instagram (this would typically need a different approach as Instagram doesn't support link sharing directly)
					   function shareToInstagram() {
					       alert("Instagram doesn't support direct link sharing. Consider sharing via direct message.");
					   }

					   // Copy the referral link to the clipboard
					   function copyLink() {
					       navigator.clipboard.writeText(referralLink).then(function() {
					           alert("Link copied to clipboard!");
					       }, function() {
					           alert("Failed to copy the link.");
					       });
					   }
					</script>
					
					<!-- Referral link to share with others -->
					               
	         </ul>
          </div>
            
             </div>
              </div><br>

    <center><h6 style="font-size: 12px;padding:5px">Copyright &#169; 2024-2025 Zikkii Education</h6> </center>
    </div>
</footer> 
</section>
<!--- footer end ---->

Message-ID: <20021012032251.22592.qmail@escalade.vistahp.com>
From: "Brian Jackson" <brian@mdrx.com>
Subject: [patch] add OpenGFS to comments of exclusive login
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 11 20:15:02 2002
Content-Type: text/plain; format=flowed; charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

this is a patch to add the address for the OpenGFS project to the comment 
for the exclusive login section of sbp2.c 

* etc.). If you're running an sbp2 device that supports multiple logins,
* and you're either running read-only filesystems or some sort of special
 - * filesystem supporting multiple hosts, then set sbp2_exclusive_login to
+ * filesystem supporting multiple hosts (you can try OpenGFS. See
+ * opengfs.sourceforge.net for more info), then set sbp2_exclusive_login to
* zero. Note: The Oxsemi OXFW911 sbp2 chipset supports up to four
* concurrent logins. 

I figured since you mention filesystems maybe you could give an example. 
Please consider applying this. 

 --Brian Jackson
OpenGFS Project




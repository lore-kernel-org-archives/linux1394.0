Date: Fri, 28 Aug 2009 22:09:25 -0700
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Accessing config ROM
Message-ID: <84F4D069F5EAC7185D6D45D2@[10.170.7.6]>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

What's the preferred way to access the config ROM of a device?

I'm porting some Windows code and it's accessing a quadlet with a "model 
ID" 52 bytes from the base of the config ROM to decide how that device will 
communicate (ie. what firmware it has). Right now it's doing a quadlet read 
at that address. Is that region already cached and available through some 
other means in Linux?




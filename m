From: Jose <joseos@okstate.edu>
Subject: Firewire Camaras stop working
Message-id: <3EC56B94.1080402@okstate.edu>
MIME-version: 1.0
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes>
 <3EA46823.3030408@okstate.edu> <1050955957.12519.35.camel@localhost>
 <3EA874B2.8010806@okstate.edu> <20030424180609.A11752@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 16 15:53:02 2003
Content-type: text/plain; format=flowed; charset=us-ascii
Content-transfer-encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,

I have two firewire cameras, I am using a 2.4.20 kernel, I wrote a code 
and I test it and it was working fine in one of the laptops (SONY VAIO 
SRX-77P).  Now I am trying to use the same program with the same kernel 
in a Dell inspiron X200 and the images begin to be seen and suddenly it 
stops working.  I look at the messages generated and I saw:

waking up dma channel ctx_1
waking up dma channel ctx_2
....

Does someone has an idea what the problem is, I am using a very slow 
frame rate because if I change to a faster one 30 fps it also stops. 
 (While in the sony vaio I can use 30 fps).

Thanks a lot

Jose





From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: Re: asynchronous write
References: <200312041758.18292.alois.flamme@gmx.de> <221100432.20031204232451@php-site.de>
In-Reply-To: <221100432.20031204232451@php-site.de>
MIME-Version: 1.0
Message-Id: <200312051634.31204.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  5 07:35:00 2003
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Matthias =?iso-8859-15?q?H=E4nel?= <matthias@php-site.de>

Hi Matthias,
Thanks for response.

> Actually,  I  had the same problems like you. First of all you have to
> know  there  is no event that's signaling a new asynchronous transfer.
> BUT  you  can  use  the  ARM (Address Range Mapping) functions. If you
> register  a  address  range assuming 0x0000000004LL till 0x000000004LL
> you  will  get a notification if someone writes to this range. 

Yes, I've registered an adressrange (1024 Bytes from 0xF0000000, access_rights 
and notification_options = RAW1394_ARM_READ|RAW1394_ARM_WRITE). I've set a 
raw1394_arm_reqhandle. The callback is going to be called after arm_register. 
Is this right?

> Use the
> appropriate  function for the asynchronous write (I can't remember).

I write from the other node to the addressspace on this node. The parameter 
node of the function raw1394_write is made up of 6 bits for node and 10 bits 
for bus.
Am I right?
Bus is 1023 and targetnode is 0 so the parameter must be 0xFFC0 ?
Now if I write to node 0 nothing will happen. Of course I do loop_iterate at 
the receiving node.
What am I doing wrong?
Do I need kernel 2.6 for this??? I thought I need 2.6 only for get_buffer.

Thanks a lot
Alois





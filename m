From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: libraw1394 config rom update patches
References: <1063055602.14216.60.camel@stevek.acms.com>
In-Reply-To: <1063055602.14216.60.camel@stevek.acms.com>
MIME-Version: 1.0
Message-Id: <200309091753.47634.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep  9 08:56:17 2003
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: linux1394-devel@lists.sourceforge.net

Hello Steve, 

On Monday 08 September 2003 23:13, you wrote:
> All,
> Here is my proposed patch to raw1394/libraw1394 to allow user space
> programs to update the 1394 ConfigROM.  This patch does depend on
> csr1212.[ch] being included in libraw1394.  I'm primarily looking for
> comments on this patch.  Should it be accepted, I would recommend that
> the libraw1394 changes be put into a config-rom branch rather than the
> trunk so that the trunk version will continue to work properly with the
> trunk version of the kernel driver.

Looks ok. I don't see any problems.  

> Also, as for including csr1212.[ch] into libraw1394, those files are
> currently licensed under the GPL.  To be included in libraw1394,
> csr1212.[ch] will need to be licensed under the LGPL as well.
>
> Francois, Ben,
> Do you or anyone else have a problem with dual licensing csr1212.[ch]
> under GPL and LGPL?

I really don't have a preference about the license.   Either license is fine 
with me.

Cheers
  Francois 

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University





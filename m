Message-ID: <4C0A96A9.7040800@s5r6.in-berlin.de>
Date: Sat, 05 Jun 2010 20:25:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] two bugs, one patch
References: <20100518145732.GA18788@redhat.com> <4BF38510.6020005@ladisch.de>
In-Reply-To: <4BF38510.6020005@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote on 2010-05-19:
> firewire: check cdev response length
> 
> Add a check that the data length in the SEND_RESPONSE ioctl is correct.
> Incidentally, this also fixes the previously wrong response length of
> software-handled lock requests.

Looks alright, except for a copy-and-paste mistake:  WARN()'s format
string should not contain a KERN_ERR prefix or other level.  I will fix
this up.
-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




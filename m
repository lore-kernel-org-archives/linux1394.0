From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: [BK PATCH] SCSI updates for 2.6.9
References: <1098137016.2011.339.camel@mulgrave>
In-Reply-To: <1098137016.2011.339.camel@mulgrave>
MIME-Version: 1.0
Message-Id: <200410182341.13648.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 21:42:01 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org
Cc: James Bottomley <James.Bottomley@SteelEye.com>, Linus Torvalds <torvalds@osdl.org>, Andrew Morton <akpm@osdl.org>, SCSI Mailing List <linux-scsi@vger.kernel.org>, willy@debian.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Monday 18 October 2004 05:03 pm, James Bottomley wrote:

> Matthew Wilcox:
>   o Add SPI-5 constants to scsi.h

This breaks Firewire SBP2 build:

  CC [M]  drivers/ieee1394/sbp2.o
In file included from drivers/ieee1394/sbp2.c:78:
drivers/ieee1394/sbp2.h:61:1: warning: "ABORT_TASK_SET" redefined
In file included from drivers/scsi/scsi.h:31,
                 from drivers/ieee1394/sbp2.c:67:
include/scsi/scsi.h:255:1: warning: this is the location of the previous definition
In file included from drivers/ieee1394/sbp2.c:78:
drivers/ieee1394/sbp2.h:62:1: warning: "LOGICAL_UNIT_RESET" redefined
In file included from drivers/scsi/scsi.h:31,
                 from drivers/ieee1394/sbp2.c:67:
include/scsi/scsi.h:267:1: warning: this is the location of the previous definition

It looks like firewire has its own set of commands with conflicting names.
Who should win?

-- 
Dmitry




Message-ID: <4BEA56D2.8030902@ladisch.de>
Date: Wed, 12 May 2010 09:20:50 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: A minor bug
References: <20100511154924.GA11700@redhat.com>
In-Reply-To: <20100511154924.GA11700@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> When an application adds or removes a config rom descriptor block with
> FW_CDEV_IOC_{ADD,REMOVE}_DESCRIPTOR, no bus reset event is generated,
> either for that application, or for other applications that have
> opened the local node device file.

When an application wants to add or remove multiple descriptors, it
would be counterproductive to have a bus reset after each change.
So I've assumed that the application is responsible for generating
the bus reset(s) after it's done.  If so, this should be documented.

(When there are multiple local nodes, the application has to generate
the bus reset for all these device files, except for those that happen
to be part of the same bus.  Oh well ...)


Regards,
Clemens




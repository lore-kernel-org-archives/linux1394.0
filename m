From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030304083303.A5438@morpheus>
References: <20030228211110.A29918@morpheus> <3E63A9FD.3000408@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E63A9FD.3000408@keyww.com>; from tgriggs@keyww.com on Mon, Mar 03, 2003 at 11:16:13AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 05:34:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

* Travis Griggs (tgriggs@keyww.com) wrote:
> Thanks tons. I really woulda been fine using the older versions. But 
> this is just great. I have tested satget/satsend and they appear to work 
> fine.

Glad to hear that!

One thing to keep in mind is that the linux-2.4 branch bus-reset
handling code is slightly different from the trunk. Neither is
necessarily better than the other - the trunk seems to work better for
me, but the linux-2.4 branch works better for some other people. So,
just remember that there are a few minor differences between linux-2.4
and trunk. I don't think it will be a major issue for you.

Regards,
Dan




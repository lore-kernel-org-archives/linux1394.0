From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Hanging on 2.4.21-pre7 ?
In-Reply-To: <20030416113829.A31493@morpheus>
Message-ID: <Pine.LNX.4.53.0304161140450.17218@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.53.0304151817400.9447@nemesis.cs.yorku.ca>
 <20030416113829.A31493@morpheus>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 08:43:08 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

> I assume you are using video1394 for capture?

Yup, I'm using video1394 for DMA capture.

>
> Is HIGHMEM enabled in your kernel config? video1394 was recently
> fixed; older versions wouldn't work with HIGHMEM.

Yup, in my kernel config the following is set:
CONFIG_HIGHMEM4G=y
CONFIG_HIGHMEM=y

But, isn't video1394 included with the kernel distribution?  If so, we
just downloaded the newest kernel yesterday so we should have the latest
video1394 right?

Thanks

-- Andrew



On Wed, 16 Apr 2003, Dan Maas wrote:

> * Andrew Hogue (hogue@cs.yorku.ca) wrote:
> > Ever since we upgraded to the new PC, my camera capture program will hang
> > while streaming data.  It happens sporadically.  And if I attempt to
> > 'kill' the process when this happens, the entire machine hangs and needs
> > to be rebooted.
>
> I assume you are using video1394 for capture?
>
> Is HIGHMEM enabled in your kernel config? video1394 was recently
> fixed; older versions wouldn't work with HIGHMEM.
>
> Regards,
> Dan
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>




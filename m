From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: dv1394
Message-ID: <20030820170904.B6711@morpheus>
References: <MPEDIOHIGFJGDKIACJKMEEAICAAA.puichi.nyam@ntlworld.com>
Mime-Version: 1.0
In-Reply-To: <MPEDIOHIGFJGDKIACJKMEEAICAAA.puichi.nyam@ntlworld.com>; from puichi.nyam@ntlworld.com on Wed, Aug 20, 2003 at 03:19:22PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 27 10:24:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ryan <puichi.nyam@ntlworld.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Ryan - Thanks for getting in touch.

First, please make sure your software is actually using dv1394, rather than
the old raw1394-based ISO API. Run 'strace -e trace=open' on the software to
check that it actually opens /dev/dv1394... rather than /dev/raw1394.

Can you please send me the *exact* syslog/dmesg error regarding iso channels?
By default dv1394 should use channel 63, which is the broadcast channel.

Also, try updating to the latest ieee1394 code from our SVN repository.
Instructions for this are at http://www.linux1394.org. The latest code includes
many bug-fixes since 2.4.20.

Regards,
Dan

* Ryan (puichi.nyam@ntlworld.com) wrote:
> hi. i'm using a japanese software call DVTS and i've got an error message
> saying IOCTRL >> cannot open the device everytime i try to send DV over a
> P2P link. i'm using kernel-2.4.20-18 at the moment..  and i have configure
> the kernel with ieee1394 support, and do modprobe everytime i use dv1394.
> >From the dmesg, i 've got an error message saying iso channel are out of
> bound.
> is there anyway i can address the above problem? i will pretty much
> appreciate if you could tell me how to solve the above problem. i look
> forward to receive your e-mail soon.




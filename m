Message-ID: <34165.63.168.60.138.1110983078.squirrel@www.dennedy.org>
Subject: Re: video1394 single-buffer patch for kernel 2.6.9
From: "Dan Dennedy" <dan@dennedy.org>
In-Reply-To: <OFAC326FAF.4A5BB83E-ONC1256FC6.004CFC43-C1256FC6.004D595A@philips.com>
References: <OFAC326FAF.4A5BB83E-ONC1256FC6.004CFC43-C1256FC6.004D595A@philips.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 16 06:26:04 2005
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: markus.tavenrath@philips.com
Cc: linux1394-devel@lists.sourceforge.net

Markus wrote:
> I've ported my single-buffer patch to kernel 2.6.9. As always I've
> testes  receiving, but not transmitting images. Could you give me some
> feedback if  it will be integrated into further versions, and if not,
> what is missing  to make it acceptable.

I started testing your patch, but it needs to merge against the latest
version of ieee1394, the patch did not cleanly apply at all, and it looked
like it would take a while to merge manually. I have been extremely busy
lately so I deferred the task for some later time. I need a patch against
the latest version of ieee1394 you can get. If you can not get ieee1394
from our subversion due to ongoing DNS issues, then please use kernel
2.6.11 with the -mm patch. Or convince some libdc1394 developers to bring
your patch up to this version. Otherwise, I do not think I am afraid I may
never get around to it.+-DRD-+






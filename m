Message-ID: <4152EB1C.5020406@ppp0.net>
From: Jan Dittmer <jdittmer@ppp0.net>
MIME-Version: 1.0
Subject: Re: Oops in dv1394_remove_host (inkl. fix)
References: <4152E890.5030500@ppp0.net>
In-Reply-To: <4152E890.5030500@ppp0.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 23 08:27:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Jan Dittmer wrote:
> I was playing around with dummyphp. When removing the pci device
> of ohci1394 I got an oops due to the missing initialization
> of the .name attribute of the dummy driver (I think).

Indeed, I just tested it and it really fixes the issue :-)

Jan




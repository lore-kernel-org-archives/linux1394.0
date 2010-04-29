From: Roland Dreier <rdreier@cisco.com>
Subject: Re: [PATCH 2/2] firewire: ohci: add MSI support
References: <4BD5667B.1030900@ladisch.de> <4BD5A6C0.3030704@s5r6.in-berlin.de>
Date: Wed, 28 Apr 2010 22:47:22 -0700
In-Reply-To: <4BD5A6C0.3030704@s5r6.in-berlin.de> (Stefan Richter's message of
	"Mon, 26 Apr 2010 16:44:16 +0200")
Message-ID: <adahbmuzu6t.fsf@roland-alpha.cisco.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

 > Does "MSI 00", "MSI: Enable-" mean they do or don't support MSI?  Asks a
 > PCIe newbie.

Yes, the fact that you see an MSI capability structure at all in the
lspci output says that the device supports MSI.  The "Enable-" means
that that MSI has not been enabled.
-- 
Roland Dreier <rolandd@cisco.com> || For corporate legal information go to:
http://www.cisco.com/web/about/doing_business/legal/cri/index.html




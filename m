From: Andrew Morton <akpm@osdl.org>
Subject: Re: [ACPI] inappropriate use of in_atomic()
Message-Id: <20050311014601.166ae43d.akpm@osdl.org>
In-Reply-To: <20050311091142.GB22415@fi.muni.cz>
References: <20050310204006.48286d17.akpm@osdl.org>
	<20050311091142.GB22415@fi.muni.cz>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 11 01:49:58 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jan Kasprzak <kas@fi.muni.cz>
Cc: paulus@samba.org, jt@bougret.hpl.hp.com, javier@tudela.mad.ttd.net, linux-fbdev-devel@lists.sourceforge.net, acpi-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, roland@topspin.com, linux-kernel@vger.kernel.org

Jan Kasprzak <kas@fi.muni.cz> wrote:
>
> This may be the cause of 
> 
>  http://bugme.osdl.org/show_bug.cgi?id=4150

Looks that way, yes.




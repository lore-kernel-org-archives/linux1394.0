Message-ID: <50E5CBFC.8090806@gmail.com>
Date: Thu, 03 Jan 2013 19:20:44 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: [PATCH] IPv6 over firewire test patch.
References: <1357236823-2784-1-git-send-email-stephan.gatzka@gmail.com>
In-Reply-To: <1357236823-2784-1-git-send-email-stephan.gatzka@gmail.com>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

O.k., here it is.

As mentioned before, this patch is just for testing purposes and 
definitely requires cleanup.

It would be great if someone could check the implementation against a 
different IPv6 over firewire implementation (MacOS X).

A ping6 in both directions should be sufficient.

Unfortunately, the patch only applies cleanly against David Millers net 
tree:
git://git.kernel.org/pub/scm/linux/kernel/git/davem/net.git

If that imposes to much problems, please let me know and I will merge 
the stuff into linux1394.

Regards,

Stephan




Message-ID: <479A1DD8.1020103@s5r6.in-berlin.de>
Date: Fri, 25 Jan 2008 18:35:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: replace subtraction with bitwise and
References: <4797AC29.1090101@redhat.com>
In-Reply-To: <4797AC29.1090101@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Replace an unnecessary subtraction with a bitwise AND when determining the
> value of ext_tcode in fw_fill_transaction() to save a cpu cycle or two in a
> somewhat critical path.

Committed to linux1394-2.6.git.  Thanks.
-- 
Stefan Richter
-=====-==--- ---= ==--=
http://arcgraph.de/sr/




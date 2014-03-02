Date: Sun, 2 Mar 2014 13:01:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2 1/3] firewire: ohci: Refactor software reset
Message-ID: <20140302130147.22503a34@stein>
In-Reply-To: <1393340264-5537-2-git-send-email-peter@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-2-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 25 Peter Hurley wrote:
> +	for (i = 0; i < 500; i--) {

This is a baroque way to write

	for (i = 0; i < 2147483647; i++) {
-- 
Stefan Richter
-=====-====- --== ---=-
http://arcgraph.de/sr/




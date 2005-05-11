Message-ID: <42827ECE.5070408@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bus reset after adding host
References: <200505111008.j4BA8jp00175@netlx014.civ.utwente.nl>
In-Reply-To: <200505111008.j4BA8jp00175@netlx014.civ.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 11 14:57:08 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
> the bus reset is missing from "hpsb_add_host".

A short reset is scheduled (i.e. submitted as delayed work to a 
workqueue) whenever the config ROM was modified. This includes the 
initial creation of the ROM as far as I understand.
-- 
Stefan Richter
-=====-=-=-= -=-= -=-==
http://arcgraph.de/sr/




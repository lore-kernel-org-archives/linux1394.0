Message-ID: <43838336.1070602@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: oops in _csr1212_destroy_keyval
References: <20051122165223.24758.qmail@web33507.mail.mud.yahoo.com>
In-Reply-To: <20051122165223.24758.qmail@web33507.mail.mud.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 22 12:48:57 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: "Phani Babu G." <phani_babu_99@yahoo.com>

Phani Babu G. wrote:
>   Some times i come across the listed oops. Its a linux 2.4.20 box using
> revision 1181.

You are obviously using the config-rom-2.4 branch of linux1394.org's 
drivers. You should either update to the very latest revision of this 
branch (rev 1181 does contain bugs WRT memory allocations/ 
deallocations) or switch to the stock linux-2.4 branch. I don't know 
though if newer driver revisions still work in Linux 2.4.20. I would 
hope so.

Changelog and last checkouts from svn.linux1394.org can be found here:
http://me.in-berlin.de/~s5r6/linux1394/historic/
If you don't need the config-rom-2.4 branch's features, the 1394 drivers 
in the latest Linux 2.4 subrelease should be fine.
-- 
Stefan Richter
-=====-=-=-= =-== =-==-
http://arcgraph.de/sr/




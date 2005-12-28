Message-ID: <43B2E67E.5020802@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be> <43B2D52A.6090505@s5r6.in-berlin.de> <43B2DE80.1080002@joow.be>
In-Reply-To: <43B2DE80.1080002@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 11:20:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Is the Makefile in svn a directly committed to the kernel tree?
> maybe some specific SVN makefile can be used?

The repo was moved to a Git tree which is maintained by Jody: 
http://kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git
Andrew and Linus pull patches from branches of this tree.

Either you ask Jody to keep a special branch for patches which are never 
meant to be merged or you simply post your patch at our tracker of 
external patches: http://sourceforge.net/tracker/?atid=352252&group_id=2252
-- 
Stefan Richter
-=====-=-=-= ==-- ===--
http://arcgraph.de/sr/





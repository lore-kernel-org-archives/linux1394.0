Message-Id: <200305181830.h4IIU0aQ024180@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV
 streams
In-Reply-To: <20030518171828.GH7136@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 18 11:31:06 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: billfink@mindspring.com

On 18 May, Ben Collins wrote to Bill Fink:
> I would just do the checkout, and then you can do things like "svn up -r 530"
> 
> Also, you missed the part where you can go to the viewcvs interface and
> download a tarball.

The "Jump to directory revision:" form does not work for me.
As a workaround, edit the URL yourself:
http://www.linux1394.org/viewcvs/ieee1394/branches/linux-2.4/?rev=900

(However, the svn client is more convenient. The last time I
compiled it myself it was fairly easy to build. Plus, the viewcvs
tarball did not contain expanded $Rev$ strings of the source
files the last time I checked.)

The branches/linux-2.4 directory did not exist in earlier
revisions like 530. The relevant directory would be trunk then.
-- 
Stefan Richter
-=====-=--== -=-= =--=-
http://arcgraph.de/sr/





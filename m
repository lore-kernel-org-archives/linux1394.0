Subject: Re: sbp2 multi-lun and software_version check for hotplug
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030320202514.GK7045@phunnypharm.org>
References: <1048190375.16849.75.camel@localhost>
	 <20030320202514.GK7045@phunnypharm.org>
Message-Id: <1048200862.7601.8.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 20 14:56:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-03-20 at 15:25, Ben Collins wrote:
> On Thu, Mar 20, 2003 at 02:59:35PM -0500, Dan Dennedy wrote:
> > I checked into the linux-2.4 branch some improvements. I added support
> > for parsing config ROM logical unit directories to nodemgr. This results
> > in hotplug associating sbp2 with each logical unit. Then, I changed sbp2
> > to do the right thing when notified with either the unit directory or
> > the logical unit directory. As a result, the Powerfile C200 DVD changer
> > is now working:
> 
> Note, I am in the middle of implementing this differently (which is why
> I had hoped to keep this patch out till I was done). I want scsi to
> recognize each LUN as a LUN. As that may only be possible with the 2.5.x
> code, the patch to the 2.4 branch isn't such a big deal, but I hope it
> doesn't cause any conflicts with support code (e.g. hotplug).

That's fine. I had trouble getting that approach to work because I do
not understand the scsi registration. I tried some to figure it out but
gave up due to deadlines and finally getting this approach to work. 

There are no known issues with linux-hotplug since I am working in that
area at the moment too. However, I am seeing issues with 1394
hotplugging of the device in question (as opposed to general resets)
with some LUNs not logging in. I get reliable results by plugging the
device and letting hotplug load sbp2 or manually loading sbp2. Again,
more testing is required between the latest revision and my previous
known stable revision.








From: Olaf Hering <olh@suse.de>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040129214005.GA19689@suse.de>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de> <20040105163622.GZ5570@phunnypharm.org> <20040129171203.GA27009@suse.de> <20040129211715.GA1788@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040129211715.GA1788@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 10:16:37 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Thu, Jan 29, Ben Collins wrote:

> > Now someone has to fill in some useful content, and rename the file to
> > something else.
> 
> Done.

thanks Ben!

only the struct content is wrong, s/_sbp2//, at least in Rev 1112


static struct device_attribute *sbp2_sysfs_sdev_attrs[] = {
        &dev_attr_ieee1394_guid,
        NULL
};


-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG




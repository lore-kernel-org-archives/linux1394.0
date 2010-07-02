Message-ID: <4C2E6BC4.9000609@s5r6.in-berlin.de>
Date: Sat, 03 Jul 2010 00:44:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/8] firewire: cdev ABI updates
References: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>
	<tkrat.00116e4425f35b7c@s5r6.in-berlin.de>
In-Reply-To: <tkrat.00116e4425f35b7c@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote on 2010-06-20:
>> Following as replies:  Proposed updates to the <linux/firewire-cdev.h>
>> ABI and to its backing implementation.  These updates are required for
>> target-type userspace drivers and in order to be able to use more than
>> one audio device with FFADO.
...
> The patches have been committed to a temporary branch called "testing"
> at the firewire drivers development repository:
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git testing
> 
>     gitweb:
>     http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=shortlog;h=refs/heads/testing
...
> The corresponding libraw1394 patches are available at the libraw1394
> mirror repository, also in a "testing" branch:
> 
>     git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing
> 
>     gitweb:
>     http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=shortlog;h=refs/heads/testing

There were no objections, hence I fetched kernel.org's linux1394-2.6.git
testing into master, pulled it into linux1394-2.6.git for-next, and
fetched kernel.org's libraw1394.git testing into fixes.
-- 
Stefan Richter
-=====-==-=- -=== ---==
http://arcgraph.de/sr/




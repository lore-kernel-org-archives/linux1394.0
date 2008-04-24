Message-ID: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
Date: Wed, 23 Apr 2008 23:56:39 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: first shot at unified libraw1394
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I have worked on unifying libraw1394 across legacy ieee1394 and the
new firewire (juju). It is mostly working in preliminary tests with
testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino. On juju,
dvgrab and test-dv crash on exit, and Kino crashes on exporting DV
over Firewire. However, I am not sure at the moment if that is a new
problem or was existing behaviour with the juju-specific libraw1394.

You can get the work in progress at
git://dennedy.org/libraw1394.git

Comments on the approach are welcome. I have the struct raw1394 as a
big union between the two subsystems' structs. Currently, this is
being switched based on context and a flag in the top-level struct. As
a result, certain functions need the top level raw1394 struct and
others just need subsystem-specific nested struct. Consequently, the
code does not appear entirely consistent and that may hamper
maintainance slightly. OTOH, the lib is not actively being improved
and this has little practical consequence.

My git repo can push to Subversion on linux1394.org; so when I feel
ready, I plan to do that.

-- 
+-DRD-+




Subject: public access to subversion down ?
From: Petr Konecny <pekon@informatics.muni.cz>
Message-ID: <qwwptndxoem.fsf@decibel.fi.muni.cz>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 07:53:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have had trouble getting the latest and greatest revisions out of the
repository in the last few days:

previously/checked/out/ieee1394 $ svn update
svn: Connection refused
svn: Can't connect to host 'svn.linux1394.org'

Cursory look at the strace log shows that it's trying to connect to
65.207.35.130:3690

Telnet to the this port gets refused connection. Am I the only one
having trouble with this ?

                                        Thanks, Petr




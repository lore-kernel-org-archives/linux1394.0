Subject: libiec61883 update
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1093658780.8987.11.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 27 19:06:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>, Kristian Hogsberg <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

FYI - I have added functions to create locally hosted plug control
registers with read and lock access, and I have added an example/test
application. This was really the last piece of functionality I feel
required for a first release. However, we should evaluate adding more
connection management procedures, and DV transmission still is not
working here, which does not appear to be a libiec61883 bug. I will work
on documenting the remainder of the undocumented public functions. Feel
free to test and supply feedback.

+-DRD-+






From: Ben Collins <bcollins@debian.org>
Subject: Re: in_bus_reset watchdog
Message-ID: <20030302231038.GE458@phunnypharm.org>
References: <OF35E0DA7B.35A15DF9-ONC1256CDD.007BCEF3@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF35E0DA7B.35A15DF9-ONC1256CDD.007BCEF3@guardianit.se>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 15:15:28 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Mar 02, 2003 at 11:36:19PM +0100, Mathias Sundman wrote:
> As I still suffer from getting stuck in a in_bus_reset state, I?d
> like to write a small "watchdog" app that monitors ieee1394 and
> reboots if I get stuck in in_bus_reset.
> 
> How can I check this from userspace? Is the only way to do this
> to parse /proc/bus/ieee1394/devices?

Why deal with a band-aide? Why not put some effort into why it is
getting stuck? If you go the band-aide route, why not just build
ohci1394 as a module and unload/load it when it occurs?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



